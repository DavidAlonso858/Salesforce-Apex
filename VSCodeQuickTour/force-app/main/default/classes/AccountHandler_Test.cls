@isTest
// ❗ private solo si es un test
private with sharing class AccountHandler_Test {
    @isTest
    static void testMethod1(){
        // GIVEN - Prepare scenario
        // Generate or Lead Test Data using Data Factory or a CSV file
        
        Test.startTest();
        // WHEN - Execute code that wants to test
        Account acc1 = AccountHandler.insertNewAccount('TestAccount', '0123456789');
        Account acc2 = AccountHandler.insertNewAccount('', '0123456789');
        
        Test.stopTest();
        // THAT - Make assertions
        Assert.areNotEqual(null, acc1, 'La cuenta se ha creado correctamente'); // comprueba que no sea null y por lo tanto se ha creado
        Assert.areNotEqual(null, acc1.Id, 'La cuenta debería tener un ID asignado');
        
        // La segunda no debe haberse creado (sí es null)
        Assert.areEqual(null, acc2, 'La cuenta no se ha creado correctamente');
    }
}