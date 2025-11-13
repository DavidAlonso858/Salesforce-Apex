@isTest
public with sharing class AccountTriggerHandlerTest {

	@testsetup static void makeData(){
		Account acct = new Account(
			Name = 'Test triggers',
			AccountNumber = '1234567890'
		);
		insert acct;

		Opportunity opp = new Opportunity();
			opp.Name = 'Opp -  ' + acct.Name;
			opp.StageName = 'Prospecting'; 
			opp.CloseDate = Date.today().addDays(30);
			opp.AccountId = acct.Id;
		insert opp;
	}

	@IsTest
	static void testAccountTriggerAfterInsert() {
		Account acct = [Select id from account];
		
		//Validar la creacion de la tarea
		List<Task> tasks = [SELECT id,Subject FROM task WHERE whatid = :acct.id];
		System.assertEquals(tasks[0].subject,'Review Account','No el tiene subject correcto');
		System.assertEquals(tasks.size(), 1, 'No se ha creado la tarea');
	}

	@IsTest
	static void testBeforeUpdateValidation() {
		//What
		Account acct = new Account(
			Name = 'Test triggers 2',
			AccountNumber = '1234567891'
		);
		insert acct;


		Opportunity opp = new Opportunity();
			opp.Name = 'Opp -  ' + acct.Name;
			opp.StageName = 'Prospecting'; 
			opp.CloseDate = Date.today().addDays(30);
			opp.AccountId = acct.Id;
		insert opp;

		//When
		try {
			acct.Type = 'Other';
			update acct;
		} catch (Exception e) {

			//Then
			System.debug('Entra en la exception');
			system.assertEquals(
				e.getMessage()
					.contains('No puedes cambiar el Type en Opp abiertas'), true, 'No hemos recibido el mensaje correcto'
			);
		}
	}

	@IsTest
	static void testafterupdateCloseOpps() {
		//What
		Account acct = new Account(
			Name = 'Test triggers 3',
			AccountNumber = '1234567892'
		);
		insert acct;

		Opportunity opp = new Opportunity();
			opp.Name = 'Opp -  ' + acct.Name;
			opp.StageName = 'Prospecting'; 
			opp.CloseDate = Date.today().addDays(30);
			opp.AccountId = acct.Id;
		insert opp;

		//When
		acct.Active__c = 'No';
		update acct;

		//That
		List<Opportunity> opps = [
			SELECT ID
			FROM Opportunity
			WHERE AccountId = :acct.id AND Stagename != 'Closed Lost'
		];
		System.assertEquals(opps.size(), 0, 'Hay oportunidades abiertas');
	}
}