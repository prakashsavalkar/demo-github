public class TriggerPracticeContactHandler {
    public static void doAfterInsert(List<Contact> newContactList){
        updateContactAmountandCount(newContactList);
    }
    public static void doAfterDelete(List<Contact> OldContactList){
        updateContactAmountandCount(OldContactList);
    }
    public static void doAfterUpdate(List<Contact> newContactList){
        updateContactAmountandCount(newContactList);
    }
    public static void doAfterUndelete(List<Contact> newContactList){
        updateContactAmountandCount(newContactList);
    }
    
    
	public static void updateContactAmountandCount(List<Contact> ContactList){
        Set<Id> conIds = new Set<Id>();
        for(Contact con : ContactList){
			conIds.add(con.AccountId);            
        }
        Map<Id, Decimal> consAmount = new Map<Id, Decimal>();
        Decimal count, total = 0;
        for(Contact con : [Select Id, AccountId, Amount__c from Contact where AccountId in: conIds]){
            if(consAmount.containskey(con.AccountId)){
                total = consAmount.get(con.AccountId);
            }
            if(con.Amount__c != null){
                total = total + con.Amount__c;
            }
             consAmount.put(con.AccountId, total);  
        }
        List<Account> accListToUpdate  = new List<Account>();
        for(Id i : consAmount.keySet()){
            Account accList = [select id, Total_Contacts__c, (Select id from Contacts) from Account where Id in: consAmount.keySet()];
            Account acc = new Account();
            acc.id = i;
            acc.Total_Amount__c = consAmount.get(i);
            acc.Total_Contacts__c = accList.Contacts.size();
            accListToUpdate.add(acc);
        }
        if(!accListToUpdate.isEmpty())
            update accListToUpdate;
    }
}