trigger OpportunityTaskTrigger on Opportunity (after insert, after update) {
    if(Trigger.isInsert || Trigger.isUpdate){
        Set<Id> accountId = new Set<Id>();
        for(Opportunity opp :Trigger.New){
            accountId.add(opp.AccountId);
        }
        map<Id ,Account> updateAct = new map<Id, Account>();
       
        decimal Total = 0;
        for(Opportunity oppList : [select id, amount, Account.id, Account.Total_Opportunity_Amount__c from Opportunity where Account.id in : accountId]){
            
            if(oppList.amount!=null){
                    Total = Total + oppList.amount;
            }
            oppList.Account.Total_Opportunity_Amount__c = Total;
            updateAct.put(oppList.AccountId,oppList.Account);
        }
         list<Account> acclst = updateAct.values();
        
        if(!updateAct.isEmpty()){
            update acclst;
        }
        List<opportunity> optoupdate = new List<opportunity>();
        List<opportunity> oppact = [select id, avg_amount__c, Account.id, Account.Total_Opportunity_Amount__c from Opportunity where Account.id in : accountId];
        for(Opportunity opoc : oppact){
            opoc.Avg_Amount__c = opoc.Account.Total_Opportunity_Amount__c / oppact.size();
            optoupdate.add(opoc);
        }
        if(!optoupdate.isEmpty()){
            if(!preventRecursion.firstCall){
                preventRecursion.firstCall = True;
                update optoupdate;
            }
        }
    }
}