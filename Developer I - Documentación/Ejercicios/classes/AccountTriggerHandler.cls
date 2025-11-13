/**
 *
 * @author Oriol
 * @description Account Trigger Handler
 * @since
 */
public class AccountTriggerHandler {


	public void execute(list<Account> newList,
						list<Account> oldList,
						Map<Id,Account> newMap,
						Map<Id,Account> oldMap) 
	{
		//Trigger Logic
		switch on Trigger.operationType {
            when AFTER_INSERT {
                //create related records
				AccountTriggerHelper.insertTaskWhenInsertAccount(newList);
            }
            when AFTER_UPDATE {
                //set value on record create
				AccountTriggerHelper.closeAllOpportunitiesWhenInactiveAccount(
					oldList,
					newList
				);
            }
            when BEFORE_UPDATE{
                //prevent deletion of sensitive data
				AccountTriggerHelper.notChangeAccountTypeWithOpenOpportunities(
					oldlist,
					newList,
					newMap
				);
            }
            when else {
                System.debug('Excepcion no controlada!!!');
            }
        }
	}
}