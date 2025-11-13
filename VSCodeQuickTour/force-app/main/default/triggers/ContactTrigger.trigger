trigger ContactTrigger on Contact (before insert) {
    if (Trigger.isBefore) {
        if (Trigger.isInsert) {
            TestDataTriggerhandler.createTestContactData(Trigger.new);
            
            System.debug('Ejecucion del trigger en insert lista old: '+Trigger.old);
            System.debug('Ejecucion del trigger en insert lista new: '+Trigger.new);
        }
    }
}