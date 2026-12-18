public class feInsertRecord {
	@AuraEnabled
    public static List<Account> insertRecord(String name, String rating, String phone){
        List<Account> accList = new List<Account>();
        Account acc = new Account();
        acc.Name = name;
        acc.Rating = rating;
        acc.Phone = phone;
        accList.add(acc);
        if(!accList.isEmpty()){
            insert accList;
        }
        return accList;
    } 
    
    @AuraEnabled(Cacheable = true)
    public static List<Account> getAccounts(){
        List<Account> accList = [Select id, name, annualrevenue, rating, Phone from Account Limit 5];
        system.debug('accList ===> '+accList);
        return accList;
    }
    
    @AuraEnabled
    public static List<Account> getAccount(){
        List<Account> accList = [Select id, Name, annualrevenue from Account Limit 15];
        system.debug('accList ===> '+accList);
        return accList;
    }
    
    @AuraEnabled
    public static List<Account> getSingleAccount(Id recId){
        system.debug('recId ===> '+recId);
        List<Account> accList = [Select id, name, annualrevenue from Account where Id =:recId];
        system.debug('accList ===> '+accList);
        return accList;
    }
    
    @AuraEnabled
    public static List<Account> searchAccount(String searchkey){
        system.debug('searchkey ===> '+searchkey);
        String srchkey = '%'+searchkey+'%';
        List<Account> accList = [Select id, name, annualrevenue from Account where name like: srchkey];
        system.debug('accList ===> '+accList);
        return accList;
    }
    
    @AuraEnabled
    public static List<Account> updateAccount(Id recId, String Name, Decimal ar){
        system.debug('recId ===> '+recId);
        system.debug('Name ===> '+Name);
        system.debug('ar ===> '+ar);
        List<Account> accUpdate = new List<Account>();
        for(Account accList : [Select id, name, annualrevenue from Account where Id =:recId]){
            if(Name != null){
                accList.name = Name;
            }
            if(ar != null){
                accList.AnnualRevenue = ar;
            }
            accUpdate.add(accList);
        }
        update accUpdate;
        system.debug('accUpdate ===> '+accUpdate);
        return accUpdate;
    }
}