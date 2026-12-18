public class asd {
    public static void OpportunityAverage(List<Opportunity> newAccList){
        Set<Id> accountId = new Set<Id>();
        for(Opportunity opp :newAccList){
            accountId.add(opp.AccountId);
        }
        
        List<opportunity> optoupdate = new List<opportunity>();
        
        for(Opportunity opoc : [select id, avg_amount__c, Account.id, Account.Total_Opportunity_Amount__c, Account.Related_Opportunities__c from Opportunity where Account.id in : accountId]){
            opoc.Avg_Amount__c = opoc.Account.Total_Opportunity_Amount__c / opoc.Account.Related_Opportunities__c;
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