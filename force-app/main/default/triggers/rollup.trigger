trigger rollup on Opportunity (after update) {
    Set<Id> accountId = new Set<Id>();
    for(Opportunity opp :Trigger.New){
        accountId.add(opp.AccountId);
    }
    Map<Id, Decimal> oppMap = new Map<Id, Decimal>();
    decimal total = 0;
    for(Opportunity oppList : [select id,accountid, amount from Opportunity where accountId in : accountId])
    {
        
        if(oppMap.containsKey(opplist.accountid)){
            total = oppMap.get(opplist.AccountId) + oppList.amount;
            oppMap.put(oppList.accountid,total);
        }else{
            oppMap.put(oppList.accountid,oppList.amount);
        }
    }
    List<Account> acclist=[select id,name,Total_Opportunity_Amount__c from account where id=:oppMap.keySet()];
    list<Account> updatelist=new list<account>();
    for(Account acc:acclist){
        if(oppMap.containsKey(acc.id)){
            acc.Total_Opportunity_Amount__c=oppMap.get(acc.id);
            updatelist.add(acc);
        }
    }
    update updatelist;
}