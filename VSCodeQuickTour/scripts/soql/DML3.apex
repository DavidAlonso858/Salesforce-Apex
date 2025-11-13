// 1. Insertar Account y Contacto relacionado usando Salesforce ID

// PASO 1: Crear e insertar el objeto padre (Account)
Account newAccount = new Account(
    Name = 'Cuenta Padre - DML',
    Industry = 'Technology',
    AccountNumber = '0123456789'
);
// Al ejecutar INSERT, Salesforce rellena newAccount.Id
insert newAccount; 

System.debug('✅ Cuenta insertada con éxito. ID de Salesforce: ' + newAccount.Id);

// PASO 2: Crear el objeto hijo (Contact) y vincularlo usando el ID de Salesforce
Contact newContact = new Contact(
    FirstName = 'Contacto',
    LastName = 'Hijo',
    // Usamos el ID de la Cuenta recién insertada para establecer la relación
    AccountId = newAccount.Id 
);

// Insertar el Contacto
insert newContact;

System.debug('✅ Contacto insertado con éxito. ID de Contacto: ' + newContact.Id);
System.debug('   Relacionado con la Cuenta: ' + newContact.AccountId);
