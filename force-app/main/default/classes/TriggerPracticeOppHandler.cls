public class TriggerPracticeOppHandler {
    public static void doAfterInsert(List<Opportunity> oppList){
        updateOppCountAmount(oppList);
    }
    public static void doAfterDelete(List<Opportunity> oppList){
        updateOppCountAmount(oppList);
    }
    public static void doAfterUpdate(List<Opportunity> oppList){
        updateOppCountAmount(oppList);
    }
    public static void doAfterUndelete(List<Opportunity> oppList){
        updateOppCountAmount(oppList);
    }
    
    public static void updateOppCountAmount(List<Opportunity> oppList){
        Set<Id> oppIds = new Set<Id>();
        for(Opportunity opps : oppList){
            oppIds.add(opps.AccountId);
            List<Account> accList = new List<Account>();
            for(Account acc : [select Id, Total_Amount__c, Related_Opportunities__c, (select id, Amount from Opportunities) from Account where Id in:oppIds]){
                acc.Related_Opportunities__c = acc.Opportunities.size();
                accList.add(acc);
            }
            if(!accList.isEmpty()){
            update accList;    
            }
            Map<Id, Decimal> oppsAmount = new Map<Id, Decimal>();
            Decimal total = 0;
            for(Opportunity opp : [select id, AccountId, Amount from Opportunity where AccountId in :oppIds]){
                if(oppsAmount.containsKey(opp.AccountId)){
                    total = oppsAmount.get(opp.AccountId);    //Returns the value to which the specified key is mapped
                }
                if(opp.Amount != null){
                    total = total + opp.Amount;
                }
                oppsAmount.put(opp.AccountId, total);
            }
            list<Account> accountUpdate = new List<Account>();
            if(!oppsAmount.isEmpty()){
                for(Id i : oppsAmount.keySet()){         //Returns a set that contains all of the keys in the map.
                    Account acc = new Account();
                    acc.Id = i;
                    acc.Total_Amount__c = oppsAmount.get(i);
                    accountUpdate.add(acc);
                }
            }
            if(!accountUpdate.isempty()){
                update accountUpdate;
            }
        }
    }
}