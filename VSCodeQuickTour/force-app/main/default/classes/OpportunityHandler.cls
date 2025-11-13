public with sharing class OpportunityHandler {

    public static void validateProductsBeforeClosedWon(List<Opportunity> newList, Map<Id, Opportunity> oldMap) {
        Set<Id> oppIdsToValidate = new Set<Id>();

        for (Opportunity opp : newList) {
            Opportunity oldOpp = oldMap.get(opp.Id);
            if (opp.StageName == 'Closed Won' && oldOpp.StageName != 'Closed Won') {
                oppIdsToValidate.add(opp.Id);
            }
        }

        if (!oppIdsToValidate.isEmpty()) {
            Map<Id, Integer> oppProductCounts = new Map<Id, Integer>();
            for (AggregateResult ar : [
                SELECT OpportunityId, COUNT(Id) qty 
                FROM OpportunityLineItem 
                WHERE OpportunityId IN :oppIdsToValidate 
                GROUP BY OpportunityId
            ]) {
                oppProductCounts.put((Id)ar.get('OpportunityId'), (Integer)ar.get('qty'));
            }

            for (Opportunity opp : newList) {
                if (oppIdsToValidate.contains(opp.Id) && !oppProductCounts.containsKey(opp.Id)) {
                    opp.addError('No se puede marcar como Closed Won sin al menos un producto asociado.');
                }
            }
        }
    }

    public static void createBillingAfterClosedWon(List<Opportunity> newList, Map<Id, Opportunity> oldMap) {
        List<Billing__c> billingsToInsert = new List<Billing__c>();
        Map<Id, Opportunity> oppMap = new Map<Id, Opportunity>();
        Set<Id> oppIds = new Set<Id>();

        for (Opportunity opp : newList) {
            Opportunity oldOpp = oldMap.get(opp.Id);
            if (opp.StageName == 'Closed Won' && oldOpp.StageName != 'Closed Won') {
                oppIds.add(opp.Id);
                oppMap.put(opp.Id, opp);
            }
        }

        if (oppIds.isEmpty()) return;

        for (Opportunity opp : oppMap.values()) {
            Billing__c billing = new Billing__c();
            billing.Account__c = opp.AccountId;
            billing.Billing_Date__c = Date.today().addDays(15);
            billing.Due_Date__c = Date.today().addDays(30);
            billing.Discount__c = opp.Discount__c;
            billing.Tax__c = opp.Tax__c;
            billingsToInsert.add(billing);
        }

        insert billingsToInsert;

        // Obtener OpportunityLineItems relacionados
        List<OpportunityLineItem> lineItems = [
            SELECT Id, OpportunityId, Quantity, UnitPrice 
            FROM OpportunityLineItem 
            WHERE OpportunityId IN :oppIds
        ];

        List<Billing_Line__c> billingLines = new List<Billing_Line__c>();

        for (OpportunityLineItem oli : lineItems) {
            Opportunity opp = oppMap.get(oli.OpportunityId);
            Billing__c relatedBilling = billingsToInsert.get(
                new List<Opportunity>(oppMap.values()).indexOf(opp)
            );

            Billing_Line__c line = new Billing_Line__c();
            line.Billing__c = relatedBilling.Id;
            line.Quantity__c = oli.Quantity;
            line.Unit_Price__c = oli.UnitPrice;
            billingLines.add(line);
        }

        if (!billingLines.isEmpty()) insert billingLines;
    }
}
