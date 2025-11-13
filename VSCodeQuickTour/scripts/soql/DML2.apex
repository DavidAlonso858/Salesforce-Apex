List<Contact> contacts = new List<Contact>();

for (Integer i = 0; i < 20; i++) {
    // Creamos contactos válidos
    Contact c = new Contact(FirstName = 'Test', LastName = 'OK' + i);
    
    // En el índice 10 (por ejemplo), creamos uno con error (sin LastName)
    if (i == 10) {
        c = new Contact(FirstName = 'ErrorContact');
    }
    
    contacts.add(c);
}

// Caso con allOrNone = true que hace que no inserte ninguno si uno es invalido
try {
    Database.SaveResult[] results = Database.insert(contacts, true);
    System.debug('✅ Inserción completada (AllOrNone = true)');
} catch (Exception e) {
    System.debug('❌ Error en inserción: ' + e.getMessage());
}

// Caso con allOrNone = false que hace que se inserten los validos aunque uno NO
Database.SaveResult[] results = Database.insert(contacts, false);

for (Database.SaveResult sr : results) {
    if (sr.isSuccess()) {
        System.debug('✅ Insertado: ' + sr.getId());
    } else {
        System.debug('❌ Error: ' + sr.getErrors()[0].getMessage());
    }
}
