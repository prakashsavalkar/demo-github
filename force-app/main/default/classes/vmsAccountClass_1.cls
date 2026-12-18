public with sharing class vmsAccountClass_1 {
    @AuraEnabled(cacheable=true)
    public static List<Account> getvmsAccountList()
    {
        Id vendorRecordTypeId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Vendor').getRecordTypeId();
        List<Account> accList = new List<Account>();
        List<Account> getvmsAccountList = [select Id, Name, Type, Industry, Rating, AnnualRevenue, Active__c from Account];
        for(Account acc :getvmsAccountList){
                accList.add(acc);
        }
        
        return accList;
    }

    @AuraEnabled(cacheable = true)
    public static list<Account> searchRecordForVendor(string searchKey) { 
        string searchWord = '%'+searchKey+'%' ;
        list<Account> accList = new list<Account>();
        for(Account acc:[select Id, Name, Type, Industry, Rating, AnnualRevenue, Active__c from Account 
                         WHERE Name LIKE: searchWord]){
                             accList.add(acc);  
                             system.debug(accList);
                         } 
        return accList; 
    }
    //soft delete vendor
    @AuraEnabled
    public static List<Account> DelVendor(string delId){
        list<Account> acclist =new list<Account>();
        for(Account acc: [Select Id, Name, Active__c from Account Where Id=:delId]){
            acclist.add(acc);
        }
         update acclist;
         return null;
    }
}