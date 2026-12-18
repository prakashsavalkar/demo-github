public class JuniorContactsTriggerHandler {
    
    public static void doAfterInsert(List<JuniorContacts__c> newJuniorContactsList){
        rollupBubble(newJuniorContactsList);
        
    }
    
    public static void rollupBubble(List<JuniorContacts__c> newJuniorContactsList){
        Set<Id> juniorIds = new Set<Id>();
        for(JuniorContacts__c jcon : newJuniorContactsList){
            if(jcon.Contact__c != null){
                juniorIds.add(jcon.Contact__c);
            }
        }
        Decimal total = 0;
        Map<Id, Decimal> JuniorContactsAmount = new Map<Id, Decimal>();
        for(JuniorContacts__c juniorCon : [Select Id, Contact__c, Amount__c from JuniorContacts__c where Contact__c in: juniorIds]){
            if(JuniorContactsAmount.containsKey(juniorCon.Contact__c)){
                total = JuniorContactsAmount.get(juniorCon.Contact__c) + juniorCon.Amount__c;
                JuniorContactsAmount.put(juniorCon.Contact__c, total);
            }
            else {
                JuniorContactsAmount.put(juniorCon.Contact__c, juniorCon.Amount__c);
            }
        }
        List<Contact> contactList = new List<Contact>();
        for(Id ids : JuniorContactsAmount.keySet()){
            Contact con = new Contact();
            con.Id = ids;
            con.Junior_Contacts_Amount__c = JuniorContactsAmount.get(ids);
            contactList.add(con);
        }
        if(!contactList.isEmpty()){
            update contactList;
        }
        
        Set<Id> accids = new Set<Id>();
        for(Contact con : [select id, AccountId from Contact where Id in: juniorIds]){
            if(con.AccountId != null){
                accids.add(con.AccountId);    
            }
            
        }
        Decimal total1 = 0;
        Map<Id, Decimal> ContactsAmount = new Map<Id, Decimal>();
        for(Contact con : [Select Id, AccountId, Amount__c from Contact where AccountId in: accids]){
            if(ContactsAmount.containsKey(con.AccountId)){
                total1 = ContactsAmount.get(con.AccountId) + con.Amount__c;
                ContactsAmount.put(con.AccountId, total1);
            }
            else {
                ContactsAmount.put(con.AccountId, con.Amount__c);
            }
        }
        List<Account> accountList = new List<Account>();
        for(Id ids : ContactsAmount.keySet()){
            Account acc = new Account();
            acc.Id = ids;
            acc.Total_Amount__c = ContactsAmount.get(ids);
            accountList.add(acc);
        }
        if(!accountList.isEmpty()){
            update accountList;
        }
    }
    
}