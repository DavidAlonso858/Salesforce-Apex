/**
 * @description       : Search for contacts
 * @author            : Cloud Coachers - OFR
 * @group             : 
 * @last modified on  : 26-09-2025
 * @last modified by  : Cloud Coachers - OFR
**/
public class ContactSearch {
	@AuraEnabled(cacheable=false)
	public static List<contact> searchForContacts(String firstName,String zipCode) {
		List<Contact> contacts = [
			SELECT ID, name
			FROM Contact
			WHERE firstname = :firstName AND MailingPostalCode = :zipCode
		];
		return contacts;
	}
}