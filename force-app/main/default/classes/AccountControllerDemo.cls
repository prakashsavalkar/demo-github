public with sharing class AccountControllerDemo {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountList() {
        return [SELECT Id, Name, Type, Industry from Account Limit 10];
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> filteredAccountType(String type){
        return [SELECT Id, Name, Type from Account WHERE Type=:type Limit 5];
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> findAccounts(String searchKey){
        String key = '%'+ searchKey + '%';
        return [SELECT Id, Name, Type, Industry, Rating, AnnualRevenue FROM Account WHERE name LIKE :key];
    }
    @AuraEnabled(cacheable = true)
    public static List<Account> fetchAccounts(String searchKey){
        String key = '%'+ searchKey + '%';
        List<Account> accList = [SELECT Id, Name, Type, Industry, Rating, AnnualRevenue FROM Account WHERE name LIKE :key];
        return accList;
   }
   @AuraEnabled
    public static List<Contact> getChildDetails(String accountId){
           List<Contact> conlist =[select id,Name,Phone,Email from Contact where accountId =: accountId];
           if(!conlist.isEmpty()){
            return conlist;
            }
            return null;
        }
    @AuraEnabled
    public static List<Opportunity> getOpportunities(String accountId){
           List<Opportunity> opplist =[select id,Name,CloseDate,StageName,Amount from Opportunity where accountId =: accountId];
           if(!opplist.isEmpty()){
            return opplist;
            }
            return null;
        }    
        @AuraEnabled(cacheable = true)
        public static List<Account> getAccountsDrag(){
            List<Account> accList = [SELECT Id, Name, Type, Industry, Rating, AnnualRevenue FROM Account LIMIT 5];
            return accList;
       }
       @AuraEnabled(cacheable = true)
       public static List<Account> getAccounts(){
           List<Account> accList = [SELECT Name, Type, Industry, Rating, AnnualRevenue FROM Account LIMIT 5];
           return accList;
      }
      @AuraEnabled(cacheable=true)
    public static List<Account> findAccountsbyId(String userId){
        String recId = userId;
        System.debug('searchKey >>>>> '+recId);
        List<Account> accList = [SELECT Id, Name, Type, Industry, Rating, AnnualRevenue FROM Account WHERE Id =:recId];
        System.debug('accList >>>>> '+accList);
        return accList;
    }
    }