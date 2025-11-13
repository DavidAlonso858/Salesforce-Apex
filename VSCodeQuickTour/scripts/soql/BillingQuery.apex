// Consulta SOQL: obtiene Billing__c y sus Billing_lines__r
List<Billing__c> billings = [
    SELECT Id,
           Name,
           Total__c,
           Account__r.Name,
           Account__r.Industry,
           (SELECT Id, Name, Total__c FROM Billings_lines__r)
    FROM Billing__c
];

// Recorremos los resultados
for (Billing__c b : billings) {
    System.debug('🔹 Billing: ' + b.Name + 
                 ' | Total: ' + b.Total__c + 
                 ' | Account: ' + b.Account__r.Name + 
                 ' | Industry: ' + b.Account__r.Industry);
    
    // Ahora recorremos sus líneas hijas
    for (Billing_Line__c line : b.Billings_lines__r) {
        System.debug('   ↳ Billing Line → ' + 
                     line.Name + ' | Total: ' + line.Total__c);
    }
}