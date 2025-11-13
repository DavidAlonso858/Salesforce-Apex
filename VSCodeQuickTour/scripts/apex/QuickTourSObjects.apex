Account acc = new Account();
acc.Name = 'TechNove Solutions';
acc.Phone = '654321987';
acc.Industry = 'Technology';
acc.AccountNumber = '1234567890';
insert acc; // para insertar los datos

System.debug('🟩 Nueva account creada: ' + acc.Id); // solo el id para confirmar
// que esta creado y no el objeto entero que es muy largo

Opportunity opp = new Opportunity();
opp.Name = 'Demo Opportunity - '+ acc.Name;
opp.AccountId = acc.Id;
opp.StageName = 'Prospecting';
opp.CloseDate = Date.today().addDays(15);
opp.Amount = 5000;
insert opp;

System.debug('🟩 Nueva opportunitty creada: ' + opp.Id);

// OBJETO PERSONALIZADO
Billing__c bill = new Billing__c();
bill.Account__c = acc.Id;
insert bill;
System.debug('🟩 Nueva billing creada: ' + bill.Id);

Account acc1 = new Account();
    acc1.Name = 'TechNove Solutions';
    acc1.Phone = '654321987';
    acc1.Industry = 'Technology';
    acc1.AccountNumber = '1234567890';

System.debug(acc1);