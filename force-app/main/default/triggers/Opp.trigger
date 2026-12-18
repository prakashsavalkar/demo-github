//stage closed won then cllose date to today

trigger Opp on Opportunity (before update) {
        for(Opportunity opp : Trigger.New){
            if(opp.StageName == 'Closed Won'){
                opp.CloseDate = system.today();
            }
    }
}