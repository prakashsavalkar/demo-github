trigger CaseTrigger on Case (before insert, after update) {
    if(Trigger.isBefore && Trigger.isInsert){
        //CaseTriggerHandler.doBeforeInsert(Trigger.new);
        
    }
    
    if(Trigger.isAfter && Trigger.isUpdate){
        CaseTriggerHandler.doAfterUpdate(Trigger.new, Trigger.OldMap);
    }
    if(Trigger.isAfter && Trigger.isDelete){
        CaseTriggerHandler.doAfterUpdate(Trigger.Old, null);
    }

}