trigger AccountSFTrigger on Account (before insert, after insert, before update, after update, before delete) {
    if(Trigger.isBefore && Trigger.isInsert)
    {
        AccountSFTriggerHandler.doBeforeInsert(Trigger.New);
    }
    if(Trigger.isAfter && Trigger.isInsert)
    {
        if(!preventRecursion.firstCall){
            preventRecursion.firstCall = true;
        AccountSFTriggerHandler.doAfterInsert(Trigger.New);    
        }
        
        AccountSFTriggerHandler.updateContactAmount(Trigger.New);
    }
    if(Trigger.isBefore && Trigger.isUpdate)
    {
        AccountSFTriggerHandler.doBeforeUpdate(Trigger.New);
    }
    if(Trigger.isAfter && Trigger.isUpdate)
    {
        AccountSFTriggerHandler.doAfterUpdate(Trigger.New, Trigger.OldMap);
        AccountSFTriggerHandler.updateContactAmount(Trigger.New);
    }
    if(Trigger.isBefore && Trigger.isDelete)
    {
       AccountSFTriggerHandler.doBeforeDelete(Trigger.Old);
    }
    if(Trigger.isAfter && Trigger.isDelete)
    {
        //code for After Delete
    }
}