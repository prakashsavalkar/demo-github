// Handler class for Account trigger events
public class AccountBeforeUpdateHandler {
    public static void doAfterInsert(List<Account> newAccountList){
       // createContactUpdateField(newAccountList);
    }
    public static void doAfterUpdate(List<Account> newAccountList){
       		createContactUpdateField(newAccountList);
      	  //createContactMarkPrimary(newAccountList);		
    }
    public static void doBeforeUpdate(List<Account> newAccountList){
       	//	avoidAccountUpdate(newAccountList);
      	  //createContactMarkPrimary(newAccountList);
      	  demoTriggerPrac(newAccountList);
    }
    
    public static void doBeforeInsert(List<Account> newAccountList){
       	//	avoidAccountUpdate(newAccountList);
      	  //createContactMarkPrimary(newAccountList);
      	  demoTriggerPrac(newAccountList);
          dupeCheckError(newAccountList);	
    }
    
    Public Static Void dupeCheckError(List<Account> newAccList){
		
		if(newAccList != null){
			Set<String> currentName = new Set<String>();
			for(Account acc : newAccList){
				currentName.add(acc.Name);
			}
			List<Account> accName = [Select Name from Account where name in: currentName];
			for(Account accList : newAccList){
				if(accName.size()>0){
					accList.addError('Account with this name already exists...!');
				}
			}
		}
	}
    
    public static void demoTriggerPrac(List<Account> newAccountList){
        Set<Id> ownerId = new Set<Id>();
        for(Account acc : newAccountList){
            ownerId.add(acc.OwnerId);
        }
        Map<Id, String> ownerName = new Map<Id, String>();
        for(User u : [select Id, Name from User where id in: ownerId]){
            ownerName.put(u.Id, u.name);
        }
        for(Account acc : newAccountList){
            if(ownerName.containsKey(acc.OwnerId)){
                acc.Description = ownerName.get(acc.OwnerId);
            }
        }
    }
    
    public static void createContactMarkPrimary(List<Account> newAccountList){
        Set<Id> accountIds = new Set<Id>();
        for(Account acc : newAccountList){
            accountIds.add(acc.Id);
        }
        List<Contact> conList = new List<Contact>();
        List<Contact> addconList = new List<Contact>();
        for(Contact conPrime : [select AccountId, PrimaryConatct__c from Contact where AccountId in: accountIds]){
            if(conPrime.PrimaryConatct__c == true){
                conPrime.PrimaryConatct__c = false;
            	conList.add(conPrime);
                }
            }
        if(!conList.isEmpty()){
            update conList;
        }
        for(Account acc : newAccountList){
            Contact con = new Contact();
            con.AccountId = acc.Id;
            con.LastName = acc.name;
            con.PrimaryConatct__c = true;
            addconList.add(con);
        }
        if(!addconList.isEmpty()){
            insert addconList;
        }
    }
    public static void createContactUpdateField(List<Account> newAccountList){
        Map<String, Set<Id>> mapToAvoidRecurrsion = new Map<String, Set<Id>>();
        Set<Id> accIds = new Set<Id>();
        if(!mapToAvoidRecurrsion.containskey('afterUpdate')){
            mapToAvoidRecurrsion.put('afterUpdate', new Set<Id>());
            system.debug('mapToAvoidRecurrsion 1 ==> '+mapToAvoidRecurrsion);
        }
        for(Account acc: newAccountList){
            if(!mapToAvoidRecurrsion.get('afterUpdate').contains(acc.Id)){
                accIds.add(acc.Id);
                mapToAvoidRecurrsion.get('afterUpdate').add(acc.Id);
            }
        }
        System.debug('Size of Set from Trigger.New ==> '+accIds.size());
        system.debug('mapToAvoidRecurrsion 2 ==> '+mapToAvoidRecurrsion);
        List<Contact> contactToUpdate = new List<Contact>();
        Set<Id> idForFuture = new Set<Id>();
        for(Account accList : [Select Id, Name, Related_Contact__c, (Select Id from Contacts) from Account Where ID in: accIds]){
            if(accList.Contacts.size()>0){
                idForFuture.add(accList.id);
            }
            else {
                Contact con = new Contact();
                con.AccountId = accList.Id;
                con.lastName = accList.Name;
                contactToUpdate.add(con);
                idForFuture.add(accList.id);
            }
        }
        if(!contactToUpdate.isEmpty()){
            insert contactToUpdate;
            DemoClassFutureMethod.updateAccountAfterInsert(idForFuture);
        }
        
        
    }
    
    public static void avoidAccountUpdate(List<Account> newAccList){
        Set<Id> accIds = new Set<Id>();
        for(Account acc : newAccList){
            accIds.add(acc.Id);
        }
        Set<Id> primaryConaccIds = new Set<Id>();
        for(Contact con : [select id, AccountId, PrimaryConatct__c from Contact where AccountId in: accIds]){
            if(con.PrimaryConatct__c){
                primaryConaccIds.add(con.AccountId);
            }
        }
        for(Account acc : newAccList){
            if(primaryConaccIds.contains(acc.Id)){
                acc.addError('Account cannot be updated because it has a Primary Contact');
            }
        }
    }
/*    
     if(!preventRecursion.firstCall){
            preventRecursion.firstCall = True;
            Set<Id> accIds = new Set<Id>();
            for(Account acc: newAccountList){
                trigger logic
            }
	If we use this & if we have records more than 200 then this strategy wont work and fire the trigger again.
	Note trigger logic is implemented in the badge of 200 records if we have 600 records to implement the trigger logic then trigger logic will execute 3 times
	but in our recurrsion case we preventing to fire our trigger second time forthe solution for that is
	
    take a set<ID>
	Set<Id> accountIds = new Set<Id>();
	Set<Id> setOfProcessedIds = new Set<Id>(); 
	for(Account acc : Trigger.New)
	{	
        if(!setOfProcessedIds.contains(acc.id))
			{
            accountIds.add(acc.Id);
			setOfProcessedIds.add(acc.id);
            }
	}
*/    
   /* When I test this trigger by inserting 1000 records then this code only worked for 200 records not for remaining 800 records so above is solution for remaining 800 records
    * public static void createContactUpdateField(List<Account> newAccountList){
        if(!preventRecursion.firstCall){
            preventRecursion.firstCall = True;
            Set<Id> accIds = new Set<Id>();
            for(Account acc: newAccountList){
                accIds.add(acc.Id);
            }
            List<Contact> contactToUpdate = new List<Contact>();
            Set<Id> idForFuture = new Set<Id>();
            for(Account accList : [Select Id, Name, Related_Contact__c, (Select Id from Contacts) from Account Where ID in: accIds]){
                if(accList.Contacts.size()>0){
                    idForFuture.add(accList.id);
                }
                else {
                    Contact con = new Contact();
                    con.AccountId = accList.Id;
                    con.lastName = accList.Name;
                    contactToUpdate.add(con);
                    idForFuture.add(accList.id);
                }
            }
            if(!contactToUpdate.isEmpty()){
                insert contactToUpdate;
                DemoClassFutureMethod.updateAccountAfterInsert(idForFuture);
            }
            
        }
    }*/
}