trigger ContactSFTrigger on Contact (after update, after insert, after Delete, after undelete) {
    if(Trigger.isBefore && Trigger.isInsert)
    {
        
    }
    if(Trigger.isAfter && Trigger.isInsert)
    {
        if(!preventRecursion.firstCall){
            preventRecursion.firstCall = true;
            ContactSFTriggerHandler.doAfterInsert(Trigger.New);
        }
    }
    if(Trigger.isBefore && Trigger.isUpdate)
    {
        
    }
    if(Trigger.isAfter && Trigger.isUpdate)
    {
        ContactSFTriggerHandler.doAfterUpdate(Trigger.New, Trigger.OldMap);
    }
    if(Trigger.isBefore && Trigger.isDelete)
    {
        
    }
    if(Trigger.isAfter && Trigger.isDelete)
    {
        ContactSFTriggerHandler.doAfterDelete(Trigger.Old);
    }
    if(Trigger.isAfter && Trigger.isUndelete)
    {
        ContactSFTriggerHandler.doAfterUndelete(Trigger.New);
    }
}