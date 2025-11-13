public with sharing class ContactAndLeadSearch {

    public static List<List<SObject>> searchContactAndLeads(String name){
		
        return [FIND :name IN ALL FIELDS RETURNING Contact(FirstName,LastName,Name),Lead(FirstName,LastName,Name)];

    }
    
}