@isTest
public class OpportunityHandler_Test {
    
    @TestSetup
    static void setup() {
        // Crear Account
        Account acc = new Account(Name = 'Test Account', AccountNumber = '1234567890');
        insert acc;
        
        // Crear Pricebook personalizado
        Pricebook2 standardPricebook = new Pricebook2(
            Id = Test.getStandardPricebookId(),
        IsActive = true
            );
        update standardPricebook;
        
        Pricebook2 customPricebook = new Pricebook2(
            Name = 'Custom Pricebook',
        IsActive = true
            );
        insert customPricebook;
        
        // Crear Producto
        Product2 prod = new Product2(
            Name = 'Test Product',
        IsActive = true
            );
        insert prod;
        
        // Crear PricebookEntry para Standard Pricebook
        PricebookEntry standardPbe = new PricebookEntry(
            Pricebook2Id = standardPricebook.Id,
        Product2Id = prod.Id,
        UnitPrice = 100,
        IsActive = true
            );
        insert standardPbe;
        
        // Crear PricebookEntry para Custom Pricebook
        PricebookEntry customPbe = new PricebookEntry(
            Pricebook2Id = customPricebook.Id,
        Product2Id = prod.Id,
        UnitPrice = 100,
        IsActive = true
            );
        insert customPbe;
    }
    
    @isTest
    static void testValidateProductsBeforeClosedWon_WithProducts() {
        // Obtener datos de setup
        Account acc = [SELECT Id FROM Account LIMIT 1];
        Pricebook2 customPricebook = [SELECT Id FROM Pricebook2 WHERE Name = 'Custom Pricebook' LIMIT 1];
        PricebookEntry pbe = [SELECT Id FROM PricebookEntry WHERE Pricebook2Id = :customPricebook.Id LIMIT 1];
        
        // Crear Opportunity
        Opportunity opp = new Opportunity(
            Name = 'Test Opp With Products',
        StageName = 'Prospecting',
        CloseDate = Date.today().addDays(30),
        AccountId = acc.Id,
        Pricebook2Id = customPricebook.Id,
        Discount__c = 10,
        Tax__c = 21
            );
        insert opp;
        
        // Agregar OpportunityLineItem
        OpportunityLineItem oli = new OpportunityLineItem(
            OpportunityId = opp.Id,
        PricebookEntryId = pbe.Id,
        Quantity = 2,
        UnitPrice = 100
            );
        insert oli;
        
        Test.startTest();
        // Cambiar a Closed Won (debería funcionar porque tiene productos)
        opp.StageName = 'Closed Won';
        update opp;
        Test.stopTest();
        
        // Verificar que se cambió correctamente
        Opportunity updatedOpp = [SELECT StageName FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('Closed Won', updatedOpp.StageName, 'La oportunidad debería estar en Closed Won');
    }
    
    @isTest
    static void testValidateProductsBeforeClosedWon_WithoutProducts() {
        // Obtener datos de setup
        Account acc = [SELECT Id FROM Account LIMIT 1];
        Pricebook2 customPricebook = [SELECT Id FROM Pricebook2 WHERE Name = 'Custom Pricebook' LIMIT 1];
        
        // Crear Opportunity sin productos
        Opportunity opp = new Opportunity(
            Name = 'Test Opp Without Products',
        StageName = 'Prospecting',
        CloseDate = Date.today().addDays(30),
        AccountId = acc.Id,
        Pricebook2Id = customPricebook.Id
            );
        insert opp;
        
        Test.startTest();
        // Intentar cambiar a Closed Won (debería fallar porque no tiene productos)
        Boolean errorOccurred = false;
        try {
            opp.StageName = 'Closed Won';
            update opp;
        } catch (DmlException e) {
            errorOccurred = true;
            System.assert(e.getMessage().contains('No se puede marcar como Closed Won'),
            'El mensaje de error debería mencionar productos asociados');
        }
        Test.stopTest();
        
        System.assert(errorOccurred, 'Debería haber ocurrido un error al actualizar sin productos');
    }
    
    @isTest
    static void testCreateBillingAfterClosedWon() {
        // Obtener datos de setup
        Account acc = [SELECT Id FROM Account LIMIT 1];
        Pricebook2 customPricebook = [SELECT Id FROM Pricebook2 WHERE Name = 'Custom Pricebook' LIMIT 1];
        PricebookEntry pbe = [SELECT Id FROM PricebookEntry WHERE Pricebook2Id = :customPricebook.Id LIMIT 1];
        
        // Crear Opportunity
        Opportunity opp = new Opportunity(
            Name = 'Test Opp For Billing',
        StageName = 'Prospecting',
        CloseDate = Date.today().addDays(30),
        AccountId = acc.Id,
        Pricebook2Id = customPricebook.Id,
        Discount__c = 15,
        Tax__c = 21
            );
        insert opp;
        
        // Agregar OpportunityLineItems
        List<OpportunityLineItem> lineItems = new List<OpportunityLineItem>();
        for (Integer i = 0; i < 3; i++) {
            lineItems.add(new OpportunityLineItem(
                OpportunityId = opp.Id,
            PricebookEntryId = pbe.Id,
            Quantity = i + 1,
            UnitPrice = 100 * (i + 1)
                ));
        }
        insert lineItems;
        
        Test.startTest();
        // Cambiar a Closed Won
        opp.StageName = 'Closed Won';
        update opp;
        Test.stopTest();
        
        // Verificar que se creó el Billing
        List<Billing__c> billings = [
            SELECT Id, Account__c, Billing_Date__c, Due_Date__c, Discount__c, Tax__c 
            FROM Billing__c 
            WHERE Account__c = :acc.Id
        ];
        System.assertEquals(1, billings.size(), 'Debería haberse creado 1 Billing');
        
        Billing__c billing = billings[0];
        System.assertEquals(acc.Id, billing.Account__c, 'El Account del Billing debería coincidir');
        System.assertEquals(Date.today().addDays(15), billing.Billing_Date__c, 'La fecha de billing debería ser hoy + 15 días');
        System.assertEquals(Date.today().addDays(30), billing.Due_Date__c, 'La fecha de vencimiento debería ser hoy + 30 días');
        System.assertEquals(15, billing.Discount__c, 'El descuento debería ser 15');
        System.assertEquals(21, billing.Tax__c, 'El impuesto debería ser 21');
        
        // Verificar que se crearon las Billing Lines
        List<Billing_Line__c> billingLines = [
            SELECT Id, Billing__c, Quantity__c, Unit_Price__c 
            FROM Billing_Line__c 
            WHERE Billing__c = :billing.Id
        ];
        System.assertEquals(3, billingLines.size(), 'Deberían haberse creado 3 Billing Lines');
    }
    
    @isTest
    static void testMultipleOpportunitiesClosedWon() {
        // Obtener datos de setup
        Account acc = [SELECT Id FROM Account LIMIT 1];
        Pricebook2 customPricebook = [SELECT Id FROM Pricebook2 WHERE Name = 'Custom Pricebook' LIMIT 1];
        PricebookEntry pbe = [SELECT Id FROM PricebookEntry WHERE Pricebook2Id = :customPricebook.Id LIMIT 1];
        
        // Crear múltiples Opportunities
        List<Opportunity> opps = new List<Opportunity>();
        for (Integer i = 0; i < 3; i++) {
            opps.add(new Opportunity(
                Name = 'Test Opp ' + i,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30),
            AccountId = acc.Id,
            Pricebook2Id = customPricebook.Id,
            Discount__c = 10,
            Tax__c = 21
                ));
        }
        insert opps;
        
        // Agregar productos a cada oportunidad
        List<OpportunityLineItem> lineItems = new List<OpportunityLineItem>();
        for (Opportunity opp : opps) {
            lineItems.add(new OpportunityLineItem(
                OpportunityId = opp.Id,
            PricebookEntryId = pbe.Id,
            Quantity = 1,
            UnitPrice = 100
                ));
        }
        insert lineItems;
        
        Test.startTest();
        // Cambiar todas a Closed Won
        for (Opportunity opp : opps) {
            opp.StageName = 'Closed Won';
        }
        update opps;
        Test.stopTest();
        
        // Verificar que se crearon 3 Billings
        List<Billing__c> billings = [SELECT Id FROM Billing__c WHERE Account__c = :acc.Id];
        System.assertEquals(3, billings.size(), 'Deberían haberse creado 3 Billings');
        
        // Verificar que se crearon 3 Billing Lines (una por cada Billing)
        List<Billing_Line__c> billingLines = [SELECT Id FROM Billing_Line__c WHERE Billing__c IN :billings];
        System.assertEquals(3, billingLines.size(), 'Deberían haberse creado 3 Billing Lines');
    }
    
    @isTest
    static void testNoChangesWhenNotClosedWon() {
        // Obtener datos de setup
        Account acc = [SELECT Id FROM Account LIMIT 1];
        Pricebook2 customPricebook = [SELECT Id FROM Pricebook2 WHERE Name = 'Custom Pricebook' LIMIT 1];
        
        // Crear Opportunity
        Opportunity opp = new Opportunity(
            Name = 'Test Opp Not Closed',
        StageName = 'Prospecting',
        CloseDate = Date.today().addDays(30),
        AccountId = acc.Id,
        Pricebook2Id = customPricebook.Id
            );
        insert opp;
        
        Test.startTest();
        // Cambiar a otro stage (no Closed Won)
        opp.StageName = 'Negotiation/Review';
        update opp;
        Test.stopTest();
        
        // Verificar que NO se crearon Billings
        List<Billing__c> billings = [SELECT Id FROM Billing__c WHERE Account__c = :acc.Id];
        System.assertEquals(0, billings.size(), 'No deberían haberse creado Billings');
    }
}