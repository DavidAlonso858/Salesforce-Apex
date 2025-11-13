@isTest
public with sharing class TestDataTriggerHandler_Test {
    
    @testSetup
    static void setupData() {
        // Usuario administrador
        User u = [SELECT Id FROM User WHERE Profile.Name = 'System Administrator' LIMIT 1];
        
        // Cuenta de prueba (isTest__c = true)
        Account accTest = new Account(
            Name = 'Original Test Account',
            AccountNumber = '0123456789',
            isTest__c = true,
            OwnerId = u.Id
        );
        
        // Cuenta normal (isTest__c = false)
        Account accNormal = new Account(
            Name = 'Normal Account',
            AccountNumber = '0123456789',
            isTest__c = false,
            OwnerId = u.Id
        );
        
        insert new List<Account>{ accTest, accNormal };
        
        // Contactos de prueba
        Contact conTest = new Contact(
            LastName = 'Test Contact',
            isTest__c = true,
            AccountId = accTest.Id,
            OwnerId = u.Id
        );
        
        Contact conNormal = new Contact(
            LastName = 'Normal Contact',
            isTest__c = false,
            AccountId = accNormal.Id,
            OwnerId = u.Id
        );
        
        insert new List<Contact>{ conTest, conNormal };
        
        // Oportunidades de prueba
        Opportunity oppTest = new Opportunity(
            Name = 'Test Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(10),
            isTest__c = true,
            AccountId = accTest.Id,
            OwnerId = u.Id
        );
        
        Opportunity oppNormal = new Opportunity(
            Name = 'Normal Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(10),
            isTest__c = false,
            AccountId = accNormal.Id,
            OwnerId = u.Id
        );
        
        insert new List<Opportunity>{ oppTest, oppNormal };
    }
    
    @isTest
    static void testCreateTestAccountData() {
        List<Account> accs = [SELECT Id, Name, isTest__c, Type FROM Account];
        
        Test.startTest();
        TestDataTriggerHandler.createTestAccountData(accs);
        Test.stopTest();
        
        for (Account a : accs) {
            if (a.isTest__c) {
                System.assert(a.Name.contains('Test Account'), 'El nombre debe contener "Test Account".');
                System.assertEquals('Prospect', a.Type, 'El tipo del test account debería ser "Prospect".');
            }
        }
    }
    
    @isTest
    static void testCreateAccountTasks() {
        List<Account> accs = [SELECT Id, isTest__c, OwnerId FROM Account];
        
        Test.startTest();
        TestDataTriggerHandler.createAccountTasks(accs);
        Test.stopTest();
        
        List<Task> createdTasks = [SELECT Id, Subject, WhatId FROM Task WHERE Subject = 'Review Account Data'];
        System.assert(!createdTasks.isEmpty(), 'Debe haberse creado al menos una tarea para cuentas normales.');
    }
    
    @isTest
    static void testCreateTestContactData() {
        List<Contact> cons = [SELECT Id, isTest__c, Email, OwnerId FROM Contact];
        
        Test.startTest();
        TestDataTriggerHandler.createTestContactData(cons);
        Test.stopTest();
        
        for (Contact c : cons) {
            if (c.isTest__c) {
                System.assert(c.Email.startsWith('test_'), 'El email del contacto test debe comenzar por "test_".');
            }
        }
        
        List<Task> tasks = [SELECT Id, Subject FROM Task WHERE Subject = 'Review Contact Data'];
        System.assert(!tasks.isEmpty(), 'Debe existir al menos una tarea para contactos normales.');
    }
    
    @isTest
    static void testCreateTestOpportunityData() {
        List<Opportunity> opps = [SELECT Id, isTest__c, StageName, OwnerId FROM Opportunity];
        
        Test.startTest();
        TestDataTriggerHandler.createTestOpportunityData(opps);
        Test.stopTest();
        
        for (Opportunity o : opps) {
            if (o.isTest__c) {
                System.assertEquals('Prospecting', o.StageName, 'La oportunidad de test debe tener etapa "Prospecting".');
            }
        }
        
        List<Task> tasks = [SELECT Id, Subject FROM Task WHERE Subject = 'Review Opportunity Data'];
        System.assert(!tasks.isEmpty(), 'Debe existir al menos una tarea para oportunidades normales.');
    }
}
