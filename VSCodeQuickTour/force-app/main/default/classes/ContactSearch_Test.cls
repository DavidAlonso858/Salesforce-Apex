@isTest
public with sharing class ContactSearch_Test {
    @TestSetup // creamos lo que vayamos a usar en los Test siempre aqui
    static void makeData(){
        Account acc = new Account();
        acc.AccountNumber = '0123456789';
        acc.Name = 'TestAccount';
        insert acc; // lo agregamos a la base de datos para el Test solamente
        
        Contact cnt = new Contact();
        cnt.LastName = 'TestContact';
        cnt.AccountId = acc.Id;
        insert cnt; // lo agregamos a la base de datos para el Test solamente
    }
    
    @isTest
    static void testMethod1(){
        // GIVEN - Prepare scenario
        // Generate or Lead Test Data using Data Factory or a CSV file
        
        // Buscamos el contacto preparado arriba y le agregamos el dato que necesitamos
        
        Contact cnt = [SELECT Id, Name, LastName FROM Contact LIMIT 1];
        cnt.MailingPostalCode = '12345';
        update cnt; // lo actualizamos a la base de datos para el Test solamente
        
        Test.startTest();
        // WHEN - Execute code that wants to test
        List<Contact> cntList = ContactSearch.searchForContacts(cnt.lastName, cnt.MailingPostalCode);
        
        Test.stopTest();
        // THAT - Make assertions
        Assert.isTrue(cntList.size()>0, 'La lista no tiene contactos');
        Assert.areEqual(cntList[0].Name, cnt.Name, 'El contacto no es el mismo'); // Comparamos si son iguales el de la lista
        // con el que creamos para probar
    }
    
}