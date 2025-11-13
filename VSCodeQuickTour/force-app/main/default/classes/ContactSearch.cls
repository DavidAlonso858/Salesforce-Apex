public class ContactSearch {
    
    // Método estático público que recibe dos Strings y devuelve una lista de contactos
    @AuraEnabled(Cacheable = false)
    public static List<Contact> searchForContacts(String lastName, String postalCode) {
        
        // Realizamos la consulta SOQL con los filtros
        List<Contact> contacts = [
            SELECT Id, Name
            FROM Contact
            WHERE LastName = :lastName
            AND MailingPostalCode = :postalCode
        ];
        
        return contacts;
    }
    
}