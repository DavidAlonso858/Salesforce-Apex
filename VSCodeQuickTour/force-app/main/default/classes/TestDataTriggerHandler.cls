public with sharing class TestDataTriggerhandler {
    
    public static void createTestAccountData(List<Account> newAccounts) {
        for (Account acc : newAccounts) {
            if (acc.isTest__c == true) {
                acc.Name = Date.today().format() + ' Test Account';
                acc.AccountNumber = '1234567890';
                acc.NumberOfEmployees = 1000;
                acc.Type = 'Prospect';
            }
        }
    }
    
    public static void createAccountTasks(List<Account> newAccounts) {
        List<Task> tasks = new List<Task>();
        for (Account acc : newAccounts) {
            if (acc.isTest__c == false) {
                Task t = new Task();
                t.Subject = 'Review Account Data';
                t.ActivityDate = Date.today().addDays(7);
                t.WhatId = acc.Id;
                t.OwnerId = acc.OwnerId;
                tasks.add(t);
            }
        }
        if (!tasks.isEmpty()) insert tasks;
    }
    
    public static void createTestContactData(List<Contact> newContacts) {
        List<Task> tasks = new List<Task>();
        
        for (Contact con : newContacts) {
            if (con.isTest__c == true) {
                con.FirstName = 'Test';
                con.LastName = Date.today().format() + ' Test Contact';
                con.Email = 'test_' + System.currentTimeMillis() + '@example.com';
            } else {
                Task t = new Task();
                t.Subject = 'Review Contact Data';
                t.ActivityDate = Date.today().addDays(7);
                t.WhoId = con.Id;
                t.OwnerId = con.OwnerId;
                tasks.add(t);
            }
        }
        
        if (!tasks.isEmpty()) insert tasks;
    }
    
    public static void createTestOpportunityData(List<Opportunity> newOpps) {
        List<Task> tasks = new List<Task>();
        
        for (Opportunity opp : newOpps) {
            if (opp.isTest__c == true) {
                opp.Name = Date.today().format() + ' Test Opportunity';
                opp.CloseDate = Date.today().addDays(30);
                opp.StageName = 'Prospecting';
                opp.Amount = 5000;
            } else {
                Task t = new Task();
                t.Subject = 'Review Opportunity Data';
                t.ActivityDate = Date.today().addDays(7);
                t.WhatId = opp.Id;
                t.OwnerId = opp.OwnerId;
                tasks.add(t);
            }
        }
        
        if (!tasks.isEmpty()) insert tasks;
    }
}