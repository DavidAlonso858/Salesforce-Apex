/**
 * @description       : Upser billings records
 * @author            : Cloud Coachers
 * @group             : 
 * @last modified on  : 20-02-2025
 * @last modified by  : Cloud Coachers - OFR
**/
public with sharing class UpsertBillings {
    public static void upsertBillingList(List<Billing__c> billings) {
        try{
            upsert billings SAP_ID__c;
        }catch(Exception e){
            System.debug('Exception found:'+e.getMessage()+' at line: '+e.getLineNumber());
        }
    }
}