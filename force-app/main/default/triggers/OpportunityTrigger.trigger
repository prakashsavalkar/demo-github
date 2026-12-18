trigger OpportunityTrigger on Opportunity (before insert, after insert, after delete, before update,  after update) {
    if(trigger.isBefore && trigger.isInsert){
        System.debug('Inside ==> trigger.isBefore && trigger.isInsert');
        OpportunityTriggerHandler.doBeforeInsert(Trigger.new);
    }
    if(trigger.isAfter && trigger.isInsert){
        System.debug('Inside ==> trigger.isAfter && trigger.isInsert');
        OpportunityTriggerHandler.doAfterInsert(Trigger.new);
        
    }
    if(trigger.isBefore && trigger.isUpdate){
        OpportunityTriggerHandler.doBeforeUpdate(Trigger.new);
        
    }
    if(trigger.isAfter && trigger.isUpdate){
        OpportunityTriggerHandler.doAfterUpdate(Trigger.old);
    }
    if(trigger.isAfter && trigger.isDelete){
        OpportunityTriggerHandler.doAfterDelete(Trigger.old);
    }
    
}