/**
 * @description       : Trigger account
 * @author            : Cloud Coachers - OFR
 * @group             : 
 * @last modified on  : 25-09-2025
 * @last modified by  : Cloud Coachers - OFR
**/
trigger AccountTrigger on Account(
	before insert,
	before update,
	before delete,
	after insert,
	after update,
	after delete,
	after undelete
) {
	new AccountTriggerHandler().execute(Trigger.new,Trigger.old,Trigger.newMap,Trigger.oldMap);
}