public with sharing class PipController {
    
    public static String generateJson(){
        System.JSONGenerator jp = JSON.creategenerator(true);
       	jp.writeStartObject();
        for(Account acc : [Select Id, Name from Account limit 5]){
        jp.writeStringField('Id', acc.Id);
        jp.writeStringField('Name', acc.Name);    
        }
        jp.writeEndObject();
		String result = jp.getAsString();
		return result;        
    }
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        List<Account> accList = [Select Id, name, annualrevenue, phone, industry,NumberOfEmployees from Account order by createddate desc limit 10];
        return accList;
    }
    
    @AuraEnabled
    public static List<Account> deleteSelectedRecord(Id recId) {
        system.debug('recId ===> '+recId);
        List<Account> accList = [Select Id, name from Account where id =: recId];
        system.debug('Before Delete accList size ===> '+accList.size());
        delete accList;
        system.debug('After Delete accList size ===> '+accList.size());
        return accList;
    }
    
    @AuraEnabled
    public Static List<Account> getelectedRecord(Id recId){
        List<Account> accList = [Select Id, name, Phone, Industry, AnnualRevenue from Account where id =: recId];
        return accList;
    }
    
    @AuraEnabled
    public static List<Account> createAccount(String name, String phone, String industry, decimal annualrevenue) {
        List<Account> act = new List<Account>();
        try{
            if(name != null){
                Account acc = new Account();
                acc.name = name;
                acc.AnnualRevenue = annualrevenue;
                acc.Phone = phone;
                acc.Industry = industry;
                act.add(acc);
            }
            if(!act.isEmpty()){
                insert act;
            }
        } catch(Exception e)
        {
            System.debug('Exception: ' + e.getMessage());
        }
        return act;
    }
    
    /*@AuraEnabled
    public static string updateAccount(Object data) {
        system.debug('Data ===> '+data);
        List<Account> accountsForUpdate = (List<Account>) JSON.deserialize(JSON.serialize(data),List<Account>.class);
        System.debug('accountsForUpdate ===> '+accountsForUpdate);
    try {
        update accountsForUpdate;
        return 'Success: accounts updated successfully';
    }
    catch (Exception e) {
        return 'The following exception has occurred: ' + e.getMessage();
    }
    }*/
    
    @AuraEnabled
        public static List<Account> updateAccount(String name, String phone, String industry, decimal annualrevenue, Id recId) {
            List<Account> detailsToUpdate = new List<Account>();
            for(Account accList : [Select Id, name, Phone, Industry, AnnualRevenue from Account where id =: recId]){
            	if(name != null){
                   accList.name = name;
                }
                if(phone != null){
                   accList.phone = phone;
                }
                if(industry != null){
                   accList.industry = industry;
                }
                if(annualrevenue != null){
                   accList.annualrevenue = annualrevenue;
                }
                detailsToUpdate.add(accList);
            }
            if(!detailsToUpdate.isEmpty()){
                update detailsToUpdate;
            }
        	return detailsToUpdate;
        }
    
    @AuraEnabled
    public static List<Account> fetchAccounts(String searchKey) {
        String key = '%'+ searchKey + '%';
        return [SELECT Id, Name, Type, Industry, Rating, AnnualRevenue FROM Account WHERE name LIKE :key];
   }

   @AuraEnabled(cacheable=true)
    public static List<Contact> getContacts() {
        List<Contact> conList = [Select Id, FirstName, LastName, Email from Contact order by createddate desc limit 5];
        return conList;
    }

    @AuraEnabled(cacheable=true)
    public static List<Contact> getContact(Id rec) {
        List<Contact> conList = [Select Id, FirstName, LastName, Email from Contact where Id =:rec];
        return conList;
    }
    
    @AuraEnabled
    public static List<Contact> upCon(String fname, String lname, String email, Id rec)
    {
        system.debug('fname ===> '+fname);
        system.debug('lname ===> '+lname);
        system.debug('email ===> '+email);
        system.debug('rec ===> '+rec);
        List<Contact> updateContact = new List<Contact>();
        List<Contact> conList = [select firstname, Lastname, email from Contact where Id =:rec];
        for(Contact con: conList){
            Contact conn = new Contact();
            if(con.firstname != fname){
                conn.FirstName = fname;
                updateContact.add(conn);
            }
            if(con.LastName != lname){
                conn.LastName = lname;
                updateContact.add(conn);
            }
            if(con.Email != email){
                conn.Email = email;
                updateContact.add(conn);
            }
        }
        if(!updateContact.isEmpty())
        {
            update updateContact;
        }
        return updateContact;
    }
    
  /*  @AuraEnabled
    public static List<Account> createAcc(String name, String desc, String phone){
	
        
        
    }*/
}