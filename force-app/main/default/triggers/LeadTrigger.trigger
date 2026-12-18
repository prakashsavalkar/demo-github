trigger LeadTrigger on Lead (after insert, after update, before insert) {

    if(Trigger.isInsert && Trigger.isBefore){
        LeadDupicateEmailPrevention.dupicateEmailPrevention(Trigger.new);
    }
    if(Trigger.isAfter && Trigger.isInsert)
    {
        LeadTriggerHandler.doAfterInsert(Trigger.New);
    }
    
    if(Trigger.isAfter && Trigger.isUpdate)
    {
        LeadTriggerHandler.doAfterUpdate(Trigger.New, Trigger.OldMap);
        LeadTriggerHandler.doAfterUpdate(Trigger.New);
    }
    
}