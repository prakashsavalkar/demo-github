public class ContactTriggerHandler {
    public static void doAfterUpdate(List<Contact> newContact){
        updateAccountPhone(newContact);
    }
    public static void doBeforeInsert(List<Contact> newContact){
        populateConDesc(newContact);
        avoidMorethanTwoContactCreation(newContact);
    }
    public static void doBeforeDelete(List<Contact> newContact){
        // verifyContact(newContact);
    }
    public static void populateConDesc(List<Contact> newContact){
        for(Contact con:newContact){
            con.Description='Contact created from Trigger.';
        }
    }
    
    public static void avoidMorethanTwoContactCreation(List<Contact> newContact){
        Set<Id> accIds = new Set<Id>();
        Map<Id, Integer> conMap = new Map<Id, Integer>();
        for(Contact con:newContact){
            if(con.AccountId != null){
                accIds.add(con.AccountId);
            }
        }
        for(Account acc : [Select Id, (Select Id from Contacts) from Account where Id in : accIds]){
            conMap.put(acc.id, acc.Contacts.size());
        }
        
        for(Contact con : newContact){
            if(conMap.get(con.AccountId) > 1){
				con.addError('Already has 2 contacts hence cannot create contact....!');
            }
        }
        
        
    }
    /* public static void verifyContact(List<Contact> newContact){
for(Contact con:newContact){
if(con.AccountId!=null){
con.addError('You cannot delete the Contact which is associated with Account.');
}
}*/
    public static void updateAccountPhone(List<Contact> newList){
        List<Account> accList = new List<Account>();
        Map<Id, Contact> conMap = new Map<Id, Contact>();
        for(Contact con : newList){
            if(con.AccountId != null && con.Phone != null){
                conMap.put(con.AccountId, con);
            }
        }
        for(Account acc : [Select Phone from Account where Id in: conMap.keySet()]){
            acc.Phone = conMap.get(acc.Id).Phone;
            accList.add(acc);
        }
        if(!accList.isEmpty()){
            try{
                update accList;
            }
            catch(DMLException ex){
                system.debug('Error occurred while updating Account records ==> '+ex.getMessage());
            }
        }
    }
}