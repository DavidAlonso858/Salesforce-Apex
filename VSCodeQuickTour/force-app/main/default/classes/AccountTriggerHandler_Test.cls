@isTest
public with sharing class AccountTriggerHandler_Test {
    @isTest
    static void testAccountTriggerTasks() {
        // GIVEN - Prepare scenario
        // Generate or Lead Test Data using Data Factory or a CSV file
        List<Account> testAccounts = new List<Account>();
        for (Integer i = 0; i < 3; i++) {
            testAccounts.add(new Account(
                Name = 'Test Account ' + i,
            Type = 'Prospect',
            AccountNumber = '1234567890'
                ));
        }
        
        Test.startTest();
        // WHEN - Execute code that wants to test
        insert testAccounts;
        Test.stopTest();
        // THAT - Make assertions
        
        List<Task> createdTasks = [ // consulta de tareas creadas por el Trigger
            SELECT Id, Subject, ActivityDate, WhatId, OwnerId
            FROM Task
            WHERE WhatId IN :testAccounts
            ];
        
        // 3 cuentas creadas, 3 tareas creadas
        Assert.areEqual(3, createdTasks.size(), '3 cuentas por 3 tares');
        
        for (Task t : createdTasks) {
            Assert.areEqual('Review Account Data', t.Subject, 'mismo tema');
            Assert.areEqual(Date.today().addDays(7), t.ActivityDate, 'Deberian ser 7 dias despues');
        }
    }
    
    @isTest
    static void testValidationAccountWithOpenOpportunities() {
        // GIVEN - Prepare scenario
        // Generate or Lead Test Data using Data Factory or a CSV file
        Account testAcc = new Account(
            Name = 'Test Account with Opportunities',
        Type = 'Prospect',
        AccountNumber = '1234567890'
            );
        insert testAcc;
        
        Opportunity testOpp = new Opportunity(
            Name = 'Test Opportunity',
        AccountId = testAcc.Id,
        StageName = 'Prospecting',
        CloseDate = Date.today().addDays(30)
            );
        insert testOpp;
        
        testAcc.Type = 'Customer';
        
        Test.startTest();
        // WHEN - Execute code that wants to test
        try {
            update testAcc;
            // Si llega aquí, FALLA el test porque la validación NO funcionó
            System.assert(false, 'ERROR: La validación debería haber prevenido el cambio de Type');
        } catch (DmlException e) {
            System.debug('varName >>' + e.getMessage());
            System.assert(e.getMessage().contains('change Account Type'),
            '✅ Validación funcionó correctamente. Error: ' + e.getMessage());
        }
        
        Test.stopTest();
    }
    
    @isTest
    static void testValidationAccountWithoutOpenOpportunities() {
        // GIVEN - Prepare scenario
        // Generate or Lead Test Data using Data Factory or a CSV file
        Account testAcc = new Account(
            Name = 'Test Account No Open Opps',
        Type = 'Prospect',
        AccountNumber = '1234567890'
            );
        insert testAcc;
        
        // Esta vez con una oportunidad cerrada
        Opportunity testOpp = new Opportunity(
            Name = 'Closed Opportunity',
        AccountId = testAcc.Id,
        StageName = 'Closed Won',
        CloseDate = Date.today().addDays(-10)
            );
        insert testOpp;
        
        testAcc.Type = 'Customer';
        
        Test.startTest();
        // WHEN - Execute code that wants to test
        update testAcc;
        
        Test.stopTest();
        // THAT - Make assertions
        Account updatedAcc = [SELECT Id, Type FROM Account WHERE Id = :testAcc.Id];
        Assert.areEqual('Customer', updatedAcc.Type, 'Update succesfully');
    }
    
    @isTest
    static void testCloseOpenOpportunitiesYesNo() {
        // GIVEN - Prepare scenario
        // Generate or Lead Test Data using Data Factory or a CSV file
        Account testAcc = new Account(
            Name = 'Test Account',
        Type = 'Customer',
        AccountNumber = '1234567890',
        Active__c = 'Yes'
            );
        insert testAcc;
        
        // Una cerrada y otra abierta en la misma account
        List<Opportunity> testOpps = new List<Opportunity>();
        testOpps.add(new Opportunity(
            Name = 'Open Opp',
        AccountId = testAcc.Id,
        StageName = 'Negotiation',
        CloseDate = Date.today().addDays(15)
            ));
        testOpps.add(new Opportunity(
            Name = 'Closed Lost Opp',
        AccountId = testAcc.Id,
        StageName = 'Closed Lost',
        CloseDate = Date.today().addDays(-5)
            ));
        insert testOpps;
        
        testAcc.Active__c = 'No';
        
        Test.startTest();
        // WHEN - Execute code that wants to test
        update testAcc;
        
        Test.stopTest();
        // THAT - Make assertions
        // Query para comprobar
        List<Opportunity> allOpps = [
            SELECT Id, Name, StageName 
            FROM Opportunity 
            WHERE AccountId = :testAcc.Id
        ];
        
        Assert.areEqual(2, allOpps.size(), 'Should have 2 opportunities');
        Assert.areEqual('Closed Lost', allOpps[0].StageName, 'Deberia quedarse cerrada la oportunida');
        Assert.areEqual('Closed Lost', allOpps[1].StageName, 'Deberia haberse cerrado la oportunidad abierta');
    }
    
}