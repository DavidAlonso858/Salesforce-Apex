@isTest
public with sharing class AccountActions_Test {
    @isTest
    static void AccountActions_Test() {
        
        Account acc = new Account();
        acc.Name = 'Test Account';
        acc.AccountNumber = '1234567890';
        acc.AccountSource = 'Web';
        
        Account acc2 = new Account();
        acc2.Name = 'Test2 Account';
        acc2.AccountNumber = '1234567891';
        acc2.AccountSource = 'Partner';
        
        List<Account> accounts = new List<Account>();
        accounts.add(acc);
        accounts.add(acc2);
        
        insert accounts;
        
        Test.startTest();
        AccountActions.updateAccount(accounts);
        
        Test.stopTest();
        
        List<Account> accountsUpdates = [SELECT Id, Name, AccountSource FROM Account WHERE Id IN :accounts];
        
        for (Account accUpdate : accountsUpdates) {
            // comprueba si tiene valor
            Assert.areNotEqual(null, accUpdate.AccountSource, 'AccountSource no debería ser nulo.');
            // comprueba que coincide la modificacion del nombre
            Assert.isTrue(
                accUpdate.Name.endsWith('-' + accUpdate.AccountSource),
            'El nombre debería terminar con -' + accUpdate.AccountSource
                );
        }
        
    }
    
}