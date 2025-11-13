Contact c = new Contact(); // completando los campos obligatorios
c.FirstName = 'David';
c.LastName = 'Alonso';
c.Email = 'davidALO@example.com';
insert c;

System.debug('🟩 Contacto integrado: ' + c.Id);

//❌  Ejemplo mal uso ya que solo se pueden ejecutar 150 operaciones DML
try {
    for(Integer i = 0; i < 200; i++){
        Contact c = new Contact(FirstName='Pacoo', LastName='Gutierrez');
        insert c;
    }
} catch (LimitException e)  {
    System.debug('ERROR' + e.getMessage());
}catch (DmlException e){
    System.debug('ERROR' + e.getMessage());
}

// Ejemplo de buen uso de insercion en bucle <bulk insert>
List<Contact> contacts = new List<Contact>();
for (Integer i = 0; i < 200; i++) {
    contacts.add(new Contact(FirstName='Test', LastName='OK'+i));
}

insert contacts;
System.debug('✅ Se insertaron ' + contacts.size() + ' contactos.');

//❌ Ejemplo de error DML al omitir campo requerido
Contact c = new Contact();
c.FirstName = 'SinApellido';
insert c;


// 1. Creamos un contacto válido
Contact c = new Contact(FirstName='Ana', LastName='Martín');
insert c;

c.Email = 'ana.martin@example.com';
update c;
System.debug('✅ Contacto actualizado: ' + c.Id);

// ❌ 3. Intentamos insertar otro sin LastName (error)
Contact c2 = new Contact(FirstName='Error');
try {
    insert c2;
} catch (DmlException e) {
    System.debug('⚠️ Error esperado: ' + e.getMessage());
}