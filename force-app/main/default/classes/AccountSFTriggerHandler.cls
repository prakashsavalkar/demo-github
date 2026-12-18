public class AccountSFTriggerHandler {
    
    public static void doBeforeInsert(List<Account> newlistAcct)
    {
        ratingUpdate(newlistAcct);
        accountNoCannotbeNull(newlistAcct);
        preventDuplicateAccountCreation(newlistAcct);
        
    }
    public static void doAfterInsert(List<Account> newlistAcct)
    {
        system.debug('Recieved Call from After insert to create account');
        createContactonAccountCreation(newListAcct);
        createOpportunityonAccountCreation(newListAcct);
        createTaskonAccountCreation(newListAcct);
        //createThreeContactonAccountCreation(newListAcct);
        updateContactAmount(newlistAcct);
    }
    public static void doBeforeDelete(List<Account> oldlistAcct)
    {
        activeAccountDelete(oldlistAcct);
        preventDeleteClosedWonOpp(oldlistAcct);
    }
    public static void doBeforeUpdate(List<Account> newListAcct)
    {
       // updateAccountAsEligible(newListAcct);
    }
    public static void doAfterUpdate(List<Account> newListAcct, Map<Id, Account> oldMap)
    {
        
        //updateContactMailingAddress(newListAcct, oldMap);
        updateContactAmount(newlistAcct);
        closeOpenOpportunites(newlistAcct);
    }
    
    public static void ratingUpdate(List<Account> newlistAcct)
    {
        for(Account acc : newlistAcct){
            if(!newlistAcct.isEmpty() && acc.rating==null){
                acc.rating = 'Hot';
            }
        }
    }
    public static void accountNoCannotbeNull(List<Account> newListAcct)
    {
        for(Account acc : newListAcct){
            if(acc.AccountNumber==null){
                acc.adderror('Account number cannot be null..!');
            }
        }
    }
    public static void activeAccountDelete(List<Account> oldlistAcct)
    {
        for(Account acc : oldlistAcct){
            if(acc.Active__c == 'Yes'){
                acc.addError(+acc.Name+' is an active account, hence it cannot be deleted..!');
            }
        }
    }
    public static void preventDeleteClosedWonOpp(List<Account> oldlistAcct)
    {
        Set<Id> accountIds = new Set<Id>();
        for(Account acc : oldlistAcct)
        {
            if(acc.Related_Opportunities__c != null)
            {
                accountIds.add(acc.Id);
            }
        } 
        Set<Id> checkId = new Set<Id>();
        List<opportunity> opp = [SELECT id, StageName , AccountId FROM Opportunity WHERE AccountId IN:accountIds];
        for(opportunity opp1 : opp){
            if(opp1.StageName == 'Closed Won')
            {
                checkId.add(opp1.AccountId);
            }
        }
        for(Account a :oldlistAcct){
            if(checkId.contains(a.Id))
            {
                a.addError('This account cannot be deleted because it has related Opportunity whose Stage is Closed Won..!');
            }
        } 
    } 
    public static void createContactonAccountCreation(List<Account> newListAcct)
    {
        List<Contact> contactList = new List<Contact>();
        for(Account acc : newListAcct){
            Contact con = new Contact();
            con.lastName = acc.name;
            con.AccountId = acc.Id;
            con.phone = acc.phone;
            contactList.add(con);
        }
        if(!contactList.isEmpty())
            insert contactList;
    }
    /* public static void createThreeContactonAccountCreation(List<Account> newListAcct)
{
List<Contact> contactList = new List<Contact>();
for(Account acc : newListAcct){
for(integer counter = 1; counter <=3; counter++){
Contact con = new Contact();
con.lastName = acc.name+counter;
con.AccountId = acc.Id;
con.phone = acc.phone;
contactList.add(con);
}
}
if(!contactList.isEmpty())
insert contactList;
} */
    /* public static void updateContactMailingAddress(List<Account> newListAcct, Map<Id, Account> oldMap)
{
Set<Id> actIds = new Set<Id>();
for(Account acc : newListAcct)
{
If(acc.BillingCity != null && acc.BillingCity!= oldMap.get(acc.Id).BillingCity){
actIds.add(acc.Id);
}
else if(acc.BillingStreet != null && acc.BillingStreet!= oldMap.get(acc.Id).BillingStreet){
actIds.add(acc.Id);
}
else if(acc.BillingState != null && acc.BillingState!= oldMap.get(acc.Id).BillingState){
actIds.add(acc.Id);
}
else if(acc.BillingPostalCode != null && acc.BillingPostalCode!= oldMap.get(acc.Id).BillingPostalCode){
actIds.add(acc.Id);
}
else if(acc.BillingCountry != null && acc.BillingCountry!= oldMap.get(acc.Id).BillingCountry){
actIds.add(acc.Id);
}
}
List<Contact> updateContact = new List<Contact>();
for(Contact con : [select mailingstreet, mailingcity, mailingstate, mailingpostalcode, mailingcountry, AccountId,
account.BillingStreet, account.BillingCity, account.BillingState, account.BillingPostalCode, account.BillingCountry
from contact where AccountId =:actIds])
{

con.MailingStreet = con.account.BillingStreet;
con.MailingCity = con.account.BillingCity;
con.MailingState = con.account.BillingState;
con.MailingPostalCode = con.account.BillingPostalCode;
con.MailingCountry = con.account.BillingCountry;
updateContact.add(con);

}
if(!updateContact.isEmpty())
update updateContact;
}*/
    
    public static void createOpportunityonAccountCreation(List<Account> newAcctList)
    {	
        List<Opportunity> updateOpp = new List<Opportunity>();
        for(Account acc : newAcctList){
            Opportunity opp = new Opportunity();
            opp.AccountId = acc.Id;
            opp.Name = acc.Name+' Opp Created by Trigger';
            opp.CloseDate = system.today();
            opp.StageName = 'Prospecting';
            opp.Amount = 100000;
            updateOpp.add(opp);
        }
        if(!updateOpp.isEmpty())
            Insert updateOpp;
    }
    public static void createTaskonAccountCreation(List<Account> newListAcct)
    {
        List<Task> taskList = new List<Task>();
        for(Account acc : newListAcct){
            Task t = new Task();
            t.WhatId = acc.id;
            t.OwnerId = acc.OwnerId;
            t.Status = 'In Progres';
            t.Priority = 'High';
            t.Subject = 'Call..!';
            taskList.add(t);
        }
        if(!taskList.isEmpty())
            insert taskList;
    }
    public static void updateAccountAsEligible(List<Account> newListAcct)
    {
        for(Account acc : newListAcct){
            if(acc.Total_Opportunity_Amount__c > 0){
                acc.Eligible__c = True;  
            }
            else {
                acc.Eligible__c = False;  
            }
        }
    }
    
    public static void updateContactAmount(List<Account> newListAcct)
    {
        Set<Id> accIds = new Set<Id>();
        for(Account acc : newListAcct){
            if(acc.Total_Amount__c != null){
                accIds.add(acc.Id);
            }
        }
        List<Contact> updatecon = new List<Contact>();
        for(Account act : [Select id, Total_Amount__c,(Select id, name, Amount__C from contacts) from account where Id IN : accIds]){
            Decimal conAmount = act.Total_Amount__c/act.Contacts.size();
            for(Contact upCon : act.Contacts){
                upCon.Amount__c = conAmount;
                updatecon.add(upCon);
            }
        }
        if(!updatecon.isEmpty()){
            update updatecon;
        }
    }
    public static void preventDuplicateAccountCreation(List<Account> newlistAcct){
        Set<String> accountName = new Set<String>();
        for(Account acc : newlistAcct){
            accountName.add(acc.Name);
        }
        Map<String,Account> mapNameWiseAccount = new Map<String,Account>();        
        for(Account existingNames : [SELECT Id, Name FROM Account WHERE name =: accountName]){
            mapNameWiseAccount.put(existingNames.name,existingNames);
        }
        for(Account act : newlistAcct){
            if(mapNameWiseAccount.containskey(act.Name)){
                act.addError('Account with name already exists..!');
            }
        }
    }
    public static void closeOpenOpportunites(List<Account> newlistAcct){
        Set<Id> accountIds = new Set<Id>();
        for(Account acc : newlistAcct) {
            accountIds.add(acc.id);
        }
        System.debug('Inside the trigger-------------------');
        List<Opportunity> oppList = new List<Opportunity>();
        for(Opportunity opp : [Select id, stagename from Opportunity where AccountId in : accountIds
                               AND Stagename NOT IN ('Closed Won') 
                               AND CreatedDate < LAST_N_DAYS:30])
      						  {
                                   opp.stagename = 'Closed Lost';
                                   opp.CloseDate = system.today();
                                   oppList.add(opp); 
                                   System.debug('Opp contains ---------------'+opp);
                               }
        if(!oppList.isEmpty()){
            update oppList;
        }
    }
}