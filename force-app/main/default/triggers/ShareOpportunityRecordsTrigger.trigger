trigger ShareOpportunityRecordsTrigger on Opportunity (After insert) {
    if(Trigger.isBefore && Trigger.isInsert)
    {
        
    }
    if(Trigger.isAfter && Trigger.isInsert)
    {
        OpportunityShareHandler.doAfterInsert(Trigger.new);
    }
}