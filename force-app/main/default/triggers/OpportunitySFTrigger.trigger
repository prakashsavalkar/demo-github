trigger OpportunitySFTrigger on Opportunity (before insert, before update, after update, after insert, after delete) {
      if(Trigger.isBefore && Trigger.isInsert)
    {
        OpportunitySFTriggerHandler.doBeforeInsert(Trigger.new);
        
    }
    if(Trigger.isAfter && Trigger.isInsert)
    {
        OpportunitySFTriggerHandler.doAfterInsert(Trigger.new);
    }
    if(Trigger.isBefore && Trigger.isUpdate)
    {
         OpportunitySFTriggerHandler.doBeforeUpdate(Trigger.new);    
    }
    if(Trigger.isAfter && Trigger.isUpdate)
    {
        OpportunitySFTriggerHandler.doAfterUpdate(Trigger.new);
    }
    if(Trigger.isBefore && Trigger.isDelete)
    {
       
    }
    if(Trigger.isAfter && Trigger.isDelete)
    {
        OpportunitySFTriggerHandler.doAfterDelete(Trigger.old);
    }
    if(Trigger.isAfter && Trigger.isUnDelete)
    {
        
    }

}