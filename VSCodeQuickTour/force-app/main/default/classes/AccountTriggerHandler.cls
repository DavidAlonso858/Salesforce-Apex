public with sharing class AccountTriggerHandler {
    public static void accountTriggerTasks(List<Account>  newAccount) {
        List<Task> tasksList = new List<Task>();
        
        for (Account acc : newAccount){
            Task task1 = new Task();
            task1.Subject = 'Review Account Data';
            task1.ActivityDate = Date.today().addDays(7);
            task1.WhatId = acc.Id;
            task1.OwnerId = acc.OwnerId;
            tasksList.add(task1);
        }
        
        if (!tasksList.isEmpty()) {
            insert tasksList;
        }
    }
    
    public static void validationAccount(List<Account> newAccount, Map<Id, Account> oldMap){
        Set<Id> accountIdsWithTypeChange = new Set<Id>();
        
        for (Account newAcc : newAccount) {
            Account beforeAcc = oldMap.get(newAcc.Id); // antes del cambio
            if (newAcc.Type != beforeAcc.Type) {
                accountIdsWithTypeChange.add(newAcc.Id);
            }
        }
        
        if (!accountIdsWithTypeChange.isEmpty()) {
            Map<Id, Opportunity> openOppsMap = new Map<Id, Opportunity>(
                [SELECT AccountId 
                 FROM Opportunity 
                 WHERE AccountId IN :accountIdsWithTypeChange 
                 AND StageName NOT IN ('Closed Won', 'Closed Lost')] // busca oportunidades no cerradas
                );
            
            Set<Id> accountsWithOpenOpps = new Set<Id>();
            
            for (Opportunity opp : openOppsMap.values()) {
                accountsWithOpenOpps.add(opp.AccountId);
            }
            
            for (Account newAcc : newAccount) {
                if (accountsWithOpenOpps.contains(newAcc.Id) && accountIdsWithTypeChange.contains(newAcc.Id)) {
                    newAcc.addError('You can’t change Account Type if this account has an open opportunity.');
                }
            }
            
        }
    }
    
    public static void closeOpenOpportunities(List<Account> newAccount, Map<Id, Account> oldMap){
        Set<Id> accountsToCloseOpps = new Set<Id>();
        
        for (Account newAcc : newAccount) {
            Account beforeAcc = oldMap.get(newAcc.Id);
            if (beforeAcc.Active__c == 'Yes' && newAcc.Active__c == 'No') { // uso el nombre de API
                accountsToCloseOpps.add(newAcc.Id);
            }
        }
        
        if (!accountsToCloseOpps.isEmpty()) {
            List<Opportunity> oppsToClose = [
            SELECT Id, Name, StageName, AccountId
            FROM Opportunity
            WHERE AccountId IN :accountsToCloseOpps // pillar las que ha cambiado el Active
            AND StageName NOT IN ('Closed Won', 'Closed Lost')
        ];
            
            for (Opportunity opp : oppsToClose) {
                opp.StageName = 'Closed Lost';
            }
            
            if (!oppsToClose.isEmpty()) {
                update oppsToClose;
            }
            
        }
    }
    
}