
System.debug('Empezando en Apex! 👋');
System.debug('Le fecha actual es ' + DateTime.now());
System.debug('El numero actual de cuentas de la org es ' + [SELECT COUNT() FROM Account]);

Integer numerin = 27;
Double numerin2 = numerin + 10.5;
System.debug('Numerin:' + numerin);
System.debug('Numerin double:' + numerin2);


// FOR tradicional con índice
List<Account> accounts = [SELECT Id, Name FROM Account LIMIT 3];
for(Integer i = 0; i < accounts.size(); i++) {
    System.debug('Cuenta ' + i + ': ' + accounts[i].Name);
}

// FOR EACH
for(Account acc : accounts) {
    System.debug('Nombre: ' + acc.Name);
}

// SWITCH
String stage = 'Closed Won';
String message;

switch on stage {
    when 'Prospecting' {
        message = 'Inicio';
    }
    when 'Closed Won' {
        message = 'Ganada';
    }
    when 'Closed Lost' {
        message = 'Perdida';
    }
    when else {
        message = 'Desconocida';
    }
}
System.debug('Stage: ' + stage + ' - ' + message);

// IF ELSE
String industry = 'Technology';
if(industry == 'Technology') {
    System.debug('Sector Tech');
} else if(industry == 'Healthcare') {
    System.debug('Sector Salud');
} else {
    System.debug('Otro sector');
}

// Try Catch simple
try {
    Integer result = 10 / 0; // Esto fallará
} catch(Exception e) {
    System.debug('Error: ' + e.getMessage());
}

// Try Catch con DML
try {
    Account acc = new Account(); // Sin Name - fallará
    insert acc;
} catch(DmlException e) {
    System.debug('Error DML: ' + e.getMessage());
}