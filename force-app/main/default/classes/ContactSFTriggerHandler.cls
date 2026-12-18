public class ContactSFTriggerHandler {
	public static void doAfterUpdate(List<Contact> newContactList, Map<Id, Contact> oldMap)
    {
       // updateAccountBillingCity(newContactList, oldMap);
    }
    public static void doBeforeInsert(List<Contact> newConList){
        preventDuplicateRecords(newConList);
    }
    public static void doAfterInsert(List<Contact> newConList){
        updateTotalContacts(newConList);
       // createAccountOnContactInsert(newConList);
    }
    public static void doAfterDelete(List<Contact> newConList){
        updateTotalContacts(newConList);
    }
    public static void doAfterUndelete(List<Contact> newConList){
        updateTotalContacts(newConList);
    }
    public static void updateAccountBillingCity(List<Contact> newContactList, Map<Id, Contact> oldMap)
    {
        Set<Id> accIds = new Set<Id>();
        map<id,string> conmap=new map<id,string>();
        for(Contact con : newContactList){
            if(con.MailingCity !=null && con.MailingCity != oldMap.get(con.id).MailingCity){
                accIds.add(con.AccountId);
            }
        }
        
        list<contact> conlist=[select id,name,mailingcity,accountid from contact where accountid=:accIds];
        
        for(contact cons:conlist){
            if(cons.accountid!=null){
                conmap.put(cons.accountid,cons.mailingcity);
                
            }
        }
       // List<Account> updateAccount = new List<Account>();
       // for(Contact con : [select id, mailingcity, 
                        //  account.BillingCity
                         // from contact where AccountId =:accIds])
       // {
           /* for(Contact con : acc.contacts){
                acc.BillingCity = con.MailingCity;
            } updateAccount.add(acc); 
            con.account.billingcity = con.MailingCity;
            updateAccount.add(con.account);
        }
        
        if(!updateAccount.isEmpty())
            update updateAccount;*/
        list<account> acclist=[select id,name,billingcity from account where id=:conmap.keySet()];
        list<account> updatelist=new list<account>();
        for(account acc:acclist){
            acc.BillingCity=conmap.get(acc.id);
            updatelist.add(acc);
        }
        update updatelist;
    }
    public static void updateTotalContacts(List<Contact> newConList){
       	Set<ID> accids = new Set<ID>();
        for(Contact conId : newConList){
            accids.add(conId.AccountId);
        }
        List<Account> accountupdate = new List<Account>();
        for(Account acc : [Select id, Total_Contacts__c,(Select id from Contacts) from Account where Id in : accids]){
            acc.Total_Contacts__c = acc.Contacts.size();
            accountupdate.add(acc);
        }
        if(!accountupdate.isEmpty()){
            update accountupdate;
        }
    }
    public static void createAccountOnContactInsert(List<Contact> newConList){
        List<Account> accList = new List<Account>();
        for(Contact con : newConList){
            Account acc = new Account();
            acc.name = con.LastName;
            acc.AccountNumber = '12345';
            accList.add(acc);
        }
        if(!accList.isEmpty()){
            insert accList;
        }
    } 
    public static void preventDuplicateRecords(List<Contact> newConList){
        Set<Id> accIds = new Set<Id>();
        for(Contact con : newConList){
            accIds.add(con.AccountId);
        }
        Map<String, Contact> phoneMap = new Map<String, Contact>();
        Map<String, Contact> emailMap = new Map<String, Contact>();
        for(Contact cont : [Select id, Email, Phone from contact where AccountId in : accIds]){
            phoneMap.put(cont.Phone, cont);
            emailMap.put(cont.Email, cont);
        }
        
    }
    
}