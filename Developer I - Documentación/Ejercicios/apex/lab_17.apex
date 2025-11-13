//first part - create lead & contact records
string lastname = 'McEnroe';

contact c = new contact();
c.firstName = 'Pepe';
c.lastName = lastname;
insert c;

lead l = new lead();
l.firstName = 'Pepe';
l.lastName = lastname;
l.company = 'CC2';
insert l;

//second part - retrieve records
//string lastname = 'McEnroe';

list<list<SObject>> registers = ContactAndLeadSearch.searchContactAndLeads(lastname);

system.debug(registers);

for(list<SObject> people : registers){
    for (SObject person : people){
        if (person instanceOf Contact){
            contact c = (contact) person;
            system.debug('contact firstname: ' + c.firstName); 
            system.debug('contact lastname: ' + c.lastName);
        }else if (person instanceOF Lead){
            lead l = (Lead) person;
            system.debug('lead firstname: ' + l.firstName);
            system.debug('lead lastname: ' + l.lastName);
        }
    }
}
