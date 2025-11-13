// LAB 20 CORREGIDO - Usar contacto temporal
Account cuentaTemp = [SELECT Id FROM Account LIMIT 1];
Contact tempContact = new Contact(FirstName = 'Lab', LastName = 'Temporal', AccountId = cuentaTemp.Id);
insert tempContact;

System.debug('Contacto temporal creado: ' + tempContact.Id);

// Eliminar
delete tempContact;
System.debug('Contacto eliminado');

// Recuperar
List<Contact> deletedContact = [SELECT Id, Name FROM Contact WHERE Id = :tempContact.Id ALL ROWS];
undelete deletedContact;
System.debug('Contacto recuperado: ' + deletedContact[0].Name);

// Limpiar
delete deletedContact[0];
System.debug('Lab completado exitosamente');