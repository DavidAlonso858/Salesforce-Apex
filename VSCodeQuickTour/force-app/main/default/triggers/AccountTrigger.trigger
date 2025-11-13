trigger AccountTrigger on Account (before insert, after update, before update, after insert, after undelete) {
    if (Trigger.isBefore) { // Trigger Before de insertarlo en la Base de Datos
        if (Trigger.isInsert) {
            TestDataTriggerhandler.createTestAccountData(Trigger.new);

            System.debug('Ejecucion del trigger en insert lista old: '+Trigger.old);
            System.debug('Ejecucion del trigger en insert lista new: '+Trigger.new);
        }else if (Trigger.isUpdate) {
           // AccountTriggerHandler.validationAccount(Trigger.new, Trigger.oldMap);
            
            System.debug('Ejecucion del trigger en insert lista old: '+Trigger.old);
            System.debug('Ejecucion del trigger en insert lista new: '+Trigger.new);
        }
    } else { // Trigger After
        if (Trigger.isInsert) {
          //  AccountTriggerHandler.accountTriggerTasks(Trigger.new);
            TestDataTriggerHandler.createAccountTasks(Trigger.new);

            System.debug('Ejecucion del trigger after en insert lista old: '+Trigger.old);
            System.debug('Ejecucion del trigger after en insert lista new: '+Trigger.new);
        }else if(Trigger.isUpdate){
            // AccountTriggerHandler.closeOpenOpportunities(Trigger.new, Trigger.oldMap);
            
            System.debug('Ejecucion del trigger after en insert lista old: '+Trigger.old);
            System.debug('Ejecucion del trigger after en insert lista new: '+Trigger.new);
        }else if (Trigger.isUndelete)  {
            System.debug('Ejecucion del trigger after en insert lista old: '+Trigger.old);
            System.debug('Ejecucion del trigger after en insert lista new: '+Trigger.new);
            
        }
    }
    
}