public with sharing class AccountTriggerHelper {
    public static void insertTaskWhenInsertAccount(List<Account> lstNew) {
		List<Task> lstToInsert = new List<Task>();
		for (Account a : lstNew) {
			Task t = new Task();
			t.Subject = 'Review Account';
			t.ActivityDate = Date.Today().addDays(7);
			t.OwnerId = a.OwnerId;
			t.WhatId = a.Id;
			lstToInsert.add(t);
		}
		insert lstToInsert;
	}

	public static void notChangeAccountTypeWithOpenOpportunities(
		List<Account> lstOld,
		List<Account> lstNew,
		Map<Id, Account> mapNew
	) {
		// Preparo consulta
		Set<Id> setIDs = new Set<Id>();
		for (Integer i = 0; i < lstNew.size(); i++) {
			if (lstNew[i].Type != lstOld[i].Type) {
				setIDs.add(lstNew[i].Id);
			}
		}

		if (setIDs.size() > 0) {
			List<Account> lstAccounts = [
				SELECT Id
				FROM Account
				WHERE
					Id IN (
						SELECT AccountId
						FROM Opportunity
						WHERE IsClosed = false AND AccountId IN :setIDs
					)
			];
			if (lstAccounts.size() > 0) {
				for (Account acc : lstAccounts) {
					mapNew.get(acc.Id).addError('No puedes cambiar el Type en Opp abiertas.');
				}
			}
		}
	}

	public static void closeAllOpportunitiesWhenInactiveAccount(
		List<Account> lstOld,
		List<Account> lstNew
	) {

		// Preparo consulta
		Set<Id> setIDs = new Set<Id>();
		for (Integer i = 0; i < lstNew.size(); i++) {
			if (lstNew[i].Active__c == 'No' && lstOld[i].Active__c != 'No') {
				setIDs.add(lstNew[i].Id);
			}
		}

		if (setIDs.size() > 0) {
			List<Opportunity> lstOpps = [
				SELECT Id
				FROM Opportunity
				WHERE AccountId IN :setIDs AND IsClosed = false
			];
			for (Opportunity opp : lstOpps) {
				opp.Stagename = 'Closed Lost';
			}
			update lstOpps;
		}
	}
}