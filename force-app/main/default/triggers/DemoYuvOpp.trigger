trigger DemoYuvOpp on Opportunity (after insert) {
    if(trigger.isInsert){
        if(trigger.isAfter){
            Set<Id> accountId = new Set<Id>();
            for(Opportunity opp :trigger.new){
                accountId.add(opp.AccountId);
            }
            List<Account> updateAct = new List<Account>();
            for(Account acc :[select id, Related_Opportunities__c, (select id from Opportunities) from account where id in : accountId])
            {
                acc.Related_Opportunities__c = acc.Opportunities.size();
                updateAct.add(acc);
            }
            if(!updateAct.isEmpty()){
                update updateAct;
            }
        }
    }
}