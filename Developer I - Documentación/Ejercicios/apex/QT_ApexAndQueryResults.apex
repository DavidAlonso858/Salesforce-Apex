//1 - Display in log all accounts and their contacts
List<Account> lstAccoutns = [SELECT Id, Name, Industry, (SELECT Id,FirstName, LastName FROM Contacts) FROM Account];
for(Account acc : lstAccoutns){
    System.debug('Account Id: ' + acc.Name);
    System.debug('Account Name: ' + acc.Name);
    System.debug('Account Industry: ' + acc.Industry);
    for (Contact con : acc.Contacts){
        System.debug(' - Contact Id: ' + con.Id);
        System.debug(' - Contact FirstName: ' + con.FirstName);
        System.debug(' - Contact LastName: ' + con.LastName);
    }  
} 

//2 - Display in log all contacts with their Account data
List<Contact> lstContacts = [SELECT Id, Name, FirstName, LastName, Account.Id, Account.Name ,Account.Industry FROM Contact];
for(Contact con : lstContacts){
    System.debug('Contact Id: ' + con.Id);
    System.debug('Contact Name: ' + con.Name);
    System.debug('Contact FirstName: ' + con.FirstName);
    System.debug('Contact LastName: ' + con.LastName);
    Account acc = con.Account;
    System.debug('Account Id: ' + acc.Id); // System.debug('Account Id: ' + con.Account.Id);
    System.debug('Account Name: ' + acc.Name); // System.debug('Account Name: ' + con.Account.Name);
    System.debug('Account Industry: ' + acc.Industry); // System.debug('Account Industry: ' + con.Account.Industry);
    System.debug('--------------------------------');
} 

//3 - Display in log query with multi-level data 1
List<Contact> lstContacts = [SELECT Id, Name, FirstName, LastName, Account.Id, Account.Name ,Account.Industry, Account.Owner.Username, Account.Owner.Name FROM Contact];
for(Contact con : lstContacts){
    System.debug('Contact Id: ' + con.Id);
    System.debug('Contact Name: ' + con.Name);
    System.debug('Contact FirstName: ' + con.FirstName);
    System.debug('Contact LastName: ' + con.LastName);
    Account acc = con.Account;
    System.debug('Account Id: ' + acc.Id); // System.debug('Account Id: ' + con.Account.Id);
    System.debug('Account Name: ' + acc.Name); // System.debug('Account Name: ' + con.Account.Name);
    System.debug('Account Industry: ' + acc.Industry); // System.debug('Account Industry: ' + con.Account.Industry);
    System.debug('--------------------------------');
    User ownerAccount = con.Account.Owner;  // or '= acc.Owner';
    System.debug('Account Owner Id: ' + ownerAccount.Id); // System.debug('Account Owner Id: ' + con.Account.Owner.Id);
    System.debug('Account Owner Name: ' + ownerAccount.Name); // System.debug('Account Owner Name: ' + con.Account.Owner.Name);
    System.debug('Account Owner Username: ' + ownerAccount.Username); // System.debug('Account Owner Industry: ' + con.Account.Owner.Industry);
    System.debug('--------------------------------');
} 

//3.1 - Display in log query with multi-level data 2
List<Account> lstAccounts = [SELECT Id, Name, Industry, (SELECT Id,FirstName, LastName, Owner.Id, Owner.Name, Owner.Username FROM Contacts) FROM Account];
for(Account acc : lstAccounts){
    System.debug('Account Id: ' + acc.Name);
    System.debug('Account Name: ' + acc.Name);
    System.debug('Account Industry: ' + acc.Industry);
    for (Contact con : acc.Contacts){
        System.debug(' - Contact Id: ' + con.Id);
        System.debug(' - Contact FirstName: ' + con.FirstName);
        System.debug(' - Contact LastName: ' + con.LastName);
        User ownerContact = con.Owner;
        System.debug(' * Contact Owner Id: ' + ownerContact.Id); // System.debug('Account Owner Id: ' + con.Account.Owner.Id);
        System.debug(' * Contact Owner Name: ' + ownerContact.Name); // System.debug('Account Owner Name: ' + con.Account.Owner.Name);
        System.debug(' * Contact Owner Username: ' + ownerContact.Username); // System.debug('Account Owner Industry: ' + con.Account.Owner.Industry);
        System.debug('--------------------------------');
    }  
}

//4 - Display Task using polymorphic field (WhatId or WhoId) - (create at least two tasks in account & opportunity)
List<Task> lstTasks = [SELECT Id, 
                                    Subject,
                                    TYPEOF What
                                        WHEN Account THEN Name, Industry, Phone, NumberOfEmployees
                                        WHEN Opportunity THEN Name,Amount, CloseDate
                                    END
                            FROM Task];
for(Task t : lstTasks){
    System.debug('Task Id: ' + t.Id);
    System.debug('Task Subject: ' + t.Subject);
    if(t.What instanceof Account){
        Account acc = t.What;
        System.debug(' - Account Name: ' + acc.Name);
        System.debug(' - Account Industry: ' + acc.Industry);
        System.debug(' - Account Phone: ' + acc.Phone);
        System.debug(' - Account NumberOfEmployees: ' + acc.NumberOfEmployees);       
    }else if(t.What instanceof Opportunity) {
       Opportunity opp = t.What;
        System.debug(' * Opportunity Name: ' + opp.Name);   
        System.debug(' * Opportunity CloseDate: ' + opp.CloseDate);   
        System.debug(' * Opportunity Amount: ' + opp.Amount);       
   }
} 
