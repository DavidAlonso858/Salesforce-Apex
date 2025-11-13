@isTest
// private solo en test
public with sharing class PruebaCuenta_Test {
    @isTest
    static void taskCreateAccount() {
        
        Test.startTest();
        Account acc1 = new Account(Name = 'Cuenta de Prueba 1', AccountNumber = '0123456789', isTest__C = false);
        
        insert acc1;
        
        Test.stopTest();
        
        List<Task> task = [ SELECT Id, WhatId, Subject, ActivityDate FROM task WHERE WhatId = :acc1.Id];
        
        // valor esperado primero y luego el real
        Assert.areEqual(2, task.size(), 'Debe haberse creado una tarea');
        Assert.areEqual('Review Account Data', task[0].Subject, 'misma asignatura');
    }
    
}