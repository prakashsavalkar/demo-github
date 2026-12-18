public with sharing class vmsAccountClass {
    @AuraEnabled(cacheable=true)
    public static List<Account> getvmsAccountList()
    {
        // Id vendorRecordTypeId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Vendor').getRecordTypeId();
        List<Account> accList = new List<Account>();
        List<Account> getvmsAccountList = [select Id, Name, Type, Industry, Rating, AnnualRevenue from Account LIMIT 5];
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

    // uploaded file download and preview
    @AuraEnabled(cacheable=true)
    public static Map<ID, String> getRelatedFilesByRecordId(String recordId) {
        // Get record file IDs        
        List<ContentDocumentLink> files = [SELECT ContentDocumentId FROM ContentDocumentLink WHERE LinkedEntityId = :recordId];
        List<ID> fileIDs = new List<ID>();
        for (ContentDocumentLink docLink : files) {
            fileIDs.add(docLink.ContentDocumentId);
        }
        
        List<ContentVersion> docs = [SELECT ContentDocumentId, FileExtension, Title 
                                     FROM ContentVersion WHERE ContentDocumentId IN : fileIDs];
        Map<ID, String> mapIdTitle = new Map<ID, String>();
        for (ContentVersion docLink : docs) {
            mapIdTitle.put(docLink.ContentDocumentId, docLink.Title);
        }
        return mapIdTitle;
    }

    //Delete file
    @AuraEnabled
    public static Map<ID, String> fileDelete(String delId) {
        List<ContentVersion> newList =New List<ContentVersion>();
        List<ContentVersion> docs = [SELECT ContentDocumentId, FileExtension, Title 
                                     FROM ContentVersion WHERE ContentDocumentId =: delId];
        for (ContentVersion docLink : docs) {
            newList.add(docLink);
        }
        update newList; 
        return null;
    }

    @AuraEnabled
    public static List<Account> getChildDetails(String recId){
        List<Account> acclist =[select (select id,Name,Phone,Email from Contacts ) from Account where ID =:recId ];
          if(!acclist.isEmpty()){
            return acclist;
        }
        return null;
        
        }

        @AuraEnabled
        public static List<Contact> getonlyChildDetails(String recId){
            List<Contact> conlist =[select id, Name, Phone, Email from Contact where Id =:recId ];
              if(!conlist.isEmpty()){
                return conlist;
            }
            return null;
            
            }
     //Contact Object for soft delete
     @AuraEnabled
    public static List<Contact> contactDelete(string delId){
        list<contact> conlist =new list<contact>();
        for(Contact can: [Select Id, Name from Contact Where Id=:delId]){
            conlist.add(can);        
        }
        update conlist;
        return conlist;
    }

    @AuraEnabled
    
    public static List<Account> getPrimaryContact(String recId)
    {
        List<Account> acclist =[select(select id,Name,Phone,Email,PrimaryConatct__c from Contacts 
                          Where PrimaryConatct__c=true ) from Account where ID =:recId ];
         if(!acclist.isEmpty()){
            return acclist;
        } 
        return null;
    }
}