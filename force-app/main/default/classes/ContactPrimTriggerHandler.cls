public class ContactPrimTriggerHandler {
    public static void doAfterInsert(List<Contact> newContactList)
    {
        //makecontactPrimary(newContactList);
        //updateAccountStatusField(newContactList);
        createAccountonContactCreation(newContactList);
    }
    
    public static void doAfterUpdate(List<Contact> newContactList)
    {
        updateAccountStatusField(newContactList);
    }
    
    public static void doBeforeInsert(List<Contact> newContactList)
    {
        makecontactPrimaryversion(newContactList);
    }
/*    
When a contact gets created then account should also get created and associate with account
	1.In account there is a field called status__c(Draft,Active ) on the time of account creation status can only set as 
	draft ,but i want on completion of this transaction status as Active
*/

    public static void createAccountonContactCreation(List<Contact> newContactList){
    /* Account creation after contact gets created */    
        List<Account> accList = new List<Account>();
        for(Contact con : newContactList){
			Account a = new Account();
			a.name = con.LastName;
			a.Status__c = 'Draft';
            accList.add(a);
        }
        //insert accounts
        if(!accList.isEmpty()){
            try{
                insert accList;
            }
            catch(Exception e){
                system.debug('Error while creating Account ::::> '+e);
			}
        }
        map<String, Account> accMap = new Map<String, Account>();
        for(Account acc : accList){
            accMap.put(acc.Name, acc);
        }
        /* Associating contact with the created Account */
        List<Contact> conListUpdate = new List<Contact>();
        for(Contact con : [Select Id, AccountId, lastName, Account.name from Contact where lastName in : accMap.keySet()]){
                con.AccountId = accMap.get(con.LastName).Id;
            	conListUpdate.add(con);
            if(accMap.get(con.LastName).Id == con.AccountId ){
                accMap.put(con.LastName , new Account (id = con.AccountId, Status__c = 'Active' ) );
            }
        }
        //update contact
        if(!conListUpdate.isEmpty()){
            try{
                update conListUpdate;
            }
            catch(Exception e){
                system.debug('Error while updating Contacts AccountId ::::> '+e);
			}
        }
        /* Making Accounts status as Active from Draft */
       /* List<Account> accActive = new List<Account>();
            for(Account acc : [Select Id, name, Status__c from Account where Id in : accMap.values()]){
            acc.Status__c = 'Active';
            accActive.add(acc);
        } */
        system.debug('accMap ::::' + accMap);
        //update account
        if(!accMap.isEmpty()){
            try{
                update accMap.Values();
            }
            catch(Exception e){
                system.debug('Error while updating Account status field ::::> '+e);
			}
        }
        
    }
    
    
    /*    
Write a trigger to update account status field.
If all the Contact has status-Completed then Account status will be updated to 'Completed'.
If all the Contact has status-Open then Account status will be updated to 'Open'.
If all the Contact has status-In_Progress then Account status will be updated to 'In_Progress'.
If the Contact has Mixed status (Completed,Open,In_Progress) then account status will be updated to 'In_Progress'.*/
    
    public static void makecontactPrimaryversion(List<Contact> newContactList){
        
                
        /* This code works fine for bulfication but uses contact name as differentiator for not making checkbox false */
        List<Contact> conList = new List<Contact>();
        Map<Id, Id> accConIds = new Map<Id, Id>();
        for(Contact con : newContactList){
            if(con.AccountId != null){
                if(!accConIds.containskey(con.AccountId)){
                    con.PrimaryConatct__c = true;
                    accConIds.put(con.AccountId, null);
                }
            }
        }
        
        for(Contact con : [Select Id, PrimaryConatct__c, AccountId from Contact where AccountId in : accConIds.keySet() and PrimaryConatct__c = true]){
            con.PrimaryConatct__c = false;
            conList.add(con);
        }
        if(!conList.isEmpty()){
            try{
				update conList;
            }
            catch(Exception e){
                System.debug('Error while updating Contacts record :::> '+conList);
            }
        }
        
    }
    
    public static void updateAccountStatusField(List<Contact> newContactList){
        Set<Id> accountIds = new Set<Id>();
        Map<Id, String> conMap = new Map<Id, String>();
        List<Account> accList = new List<Account>();
        for(Contact conList : newContactList){
            if(conList.AccountId != null && conList.Status__c != null){
                accountIds.add(conList.AccountId);
            }
        }
        for(Contact con : [Select AccountId, Status__c from contact where AccountId in: accountIds]){
            if(conMap.containsKey(con.AccountId)){
                if(conMap.get(con.AccountId) != con.Status__c){
					conMap.put(con.AccountId, 'In-Progress');
                }
            }
            else{
                conMap.put(con.AccountId, con.Status__c);
            }
        }
        for(Account acc : [Select id, Status__c from Account where Id in: conMap.keySet()]){
            acc.Status__c = conMap.get(acc.id);
            accList.add(acc);
        }
        if(!accList.isempty()){
            update accList;
        }
    }


    
    /*When Contact is inserted & associated with account then Mark the contact as primary contact & all reamining contact should not be marked as primary contact*/	
    public static void makecontactPrimary(List<Contact> newContactList)
    {
        Set<Id> accIds = new Set<Id>();
        Map<Id, List<Contact>> conMap = new Map<Id, List<Contact>>();
        Map<Id, Boolean> updateMap = new Map<Id, Boolean>(); 
        List<Contact> conUpdate = new List<Contact>();
        for(Contact con : newContactList){
            if(!conMap.containsKey(con.AccountId) && con.AccountId != null){
                conMap.put(con.AccountId, new List<Contact>{con});
            }
            else{
                conMap.get(con.AccountId).add(con);
            }
        }
        
        for(Contact conList : [Select Id, AccountId, PrimaryConatct__c, LastName from Contact where AccountId in: conMap.keySet()]){
            if(conList.PrimaryConatct__c == true){
                conList.PrimaryConatct__c = false;
                conUpdate.add(conList);
                system.debug('this is if statement');
            }
            else{
                List<Contact> makeContactPrim = conMap.get(conList.AccountId);
                integer sz = makeContactPrim.size();
                updateMap.put(makeContactPrim.get(sz-1).Id, true);	
                 system.debug('this is else statement');
            }
        }
        
        for(Id ids : updateMap.keySet()){
            Contact con = new Contact();
            con.Id = ids;
            con.PrimaryConatct__c = updateMap.get(ids);
            conUpdate.add(con);
        }
        
        update conUpdate;         
        
        /*	 Map<Id, Id> conMapOne = new Map<Id, Id>();
for(Contact con : newContactList)
{
if(con.AccountId != null)
{
conMapOne.put(con.Id, con.AccountId);
}
}	
List<Contact> contactUpdate = new List<Contact>();	
for(Contact conList : [select id, AccountId, PrimaryConatct__c from Contact where AccountId in: conMapOne.values()])  //accountIds
{
if(conMapOne.containsKey(conList.Id))
{	
conList.PrimaryConatct__c = True;
contactUpdate.add(conList);
}
else 
{
conList.PrimaryConatct__c = false;
contactUpdate.add(conList);
}	
}
if(!contactUpdate.isEmpty())
{
update contactUpdate;
}		*/
    }
    
    public static void makecontactPrimaryAfterDelete(List<Contact> newContactList){
        Set<Id> accIds = new Set<Id>();
        for(Contact con : newContactList){
            accIds.add(con.AccountId);
        }
        List<Contact> conList = new List<Contact>();
        Map<Id, Id> recentPrimContact = new Map<Id, Id>();
        for(Contact con : [Select Id, AccountID, createdDate, PrimaryConatct__c from contact where AccountId in:accIds AND PrimaryConatct__c = false order by createddate desc]){
            if(!recentPrimContact.containsKey(con.AccountId)){
                recentPrimContact.put(con.AccountId, con.Id);
            }
        }
        for(Id ids : recentPrimContact.values()){
            Contact con = new Contact();
            con.Id = ids;
            con.PrimaryConatct__c = true;
            conList.add(con);
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
}



/*
	Map<Id, List<Contact>> accConMap = new Map<Id, List<Contact>>();
        for(Contact con : newContactList){
            if(!accConMap.containsKey(con.AccountId) && con.AccountId != null){
                accConMap.put(con.AccountId, new List<Contact>{con});
            }
        }
        system.debug('accConMap ::::::::::::> '+accConMap);

*/