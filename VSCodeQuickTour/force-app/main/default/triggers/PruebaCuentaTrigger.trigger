trigger PruebaCuentaTrigger on Account (after insert) {
    
    if(Trigger.isAfter){
        if(Trigger.isInsert){
            PruebaCuenta.taskCuenta(Trigger.new);
        }
    }
}