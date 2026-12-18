trigger mocOpportunityTrigger on Opportunity (after insert, after update, after delete) {
    
    if(Trigger.isInsert && Trigger.isAfter){
        Set<Id> AccountIds = new Set<Id>(); 
        for(Opportunity opp : Trigger.New){
            if(opp.AccountId != null && opp.StageName != null){
                AccountIds.add(opp.AccountId);
            }          
        }
    }

}