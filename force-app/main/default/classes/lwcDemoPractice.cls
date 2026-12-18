public class lwcDemoPractice {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(){
        return[Select name, annualRevenue from Account Limit 1];
    }
    
    @AuraEnabled
    public static List<Account> updateAccounts(Id recId, String name, Decimal annualRevenue){
        List<Account> acc = [select id, name, annualrevenue from account where id =:recId limit 1];
        List<Account> accUpdate = new List<Account>();
        for(Account act : acc){
            if(name != null){    
                act.name = name;
            }
            if(annualRevenue != null){
                act.AnnualRevenue = annualRevenue;   
            }
            accUpdate.add(act);    
        }
        if(!accUpdate.isEmpty()){
            update accUpdate;    
        }
        return accUpdate;
    }
    
    @AuraEnabled
    public static List<Account> insertAccounts(String name, Decimal annualRevenue){
        List<Account> accInsert = new List<Account>();
        Account acc = new Account();
        acc.name = name;
        acc.AnnualRevenue = annualRevenue;
        accInsert.add(acc);
        if(!accInsert.isEmpty()){
            insert accInsert;
        }
        return accInsert;
    }
}