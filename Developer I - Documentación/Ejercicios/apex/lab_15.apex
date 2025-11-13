List<Billing__c> billings = [SELECT Id,
    Name, 
    Total__c,
    Account__r.Name,
    Account__r.Industry,
    (SELECT Id,
            Name,
            Total__c
    FROM Billing_lines__r) 
FROM Billing__c];

for ( Billing__c billing : billings){
    System.debug('Name:'+billing.Name);
    System.debug('Total:'+billing.Total__c);
    System.debug('Account Name:'+billing.Account__r.Name);
    System.debug('Account Industry:'+billing.Account__r.Industry);
    for (Billing_Line__c billingline : billing.Billing_lines__r){
        System.debug('Line name:'+billingline.Name);
        System.debug('Total line:'+billingline.Total__c);
    }
}
