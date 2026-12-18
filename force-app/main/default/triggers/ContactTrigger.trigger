trigger ContactTrigger on Contact (before insert, before delete, after update) {
    if(Trigger.isUpdate && Trigger.isAfter){
        ContactTriggerHandler.doAfterUpdate(trigger.new);
    }
    if(trigger.isInsert){
       if(trigger.isBefore){
          ContactTriggerHandler.doBeforeInsert(trigger.new);
        }
        else{
            //isAfter
        }
    }
    if(trigger.isUpdate){
        if(trigger.isBefore){
            
        }
        else{
            //isAfter
        }
    }
    if(trigger.isDelete){
        if(trigger.isBefore){
            ContactTriggerHandler.doBeforeDelete(trigger.old);
        }
        else{
            //isAfter
        }
    }
}