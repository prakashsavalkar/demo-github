public class AccountOctoberHandler {
    public static void doBeforeUpdate(List<Account> newAccList, Map<Id, Account> oldAccMap){
        updateShippingCity(newAccList, oldAccMap);
        updateSecondHighestContactAmount(newAccList);
        updateContactsAmount(newAccList);
        updateAccountName(newAccList);	
    }
    
    public static void doAfterUpdate(List<Account> newAccList, Map<Id, Account> oldAccMap){
       updateContactBillingAddress(newAccList, oldAccMap);
          
    }
    
    public static void updateAccountName(List<Account> newAccList){
        for(Account acc : newAccList){
            	    acc.Name = acc.Name + ' Trigger';
            		System.Debug('Trigger Updating Account Name '+acc.name);
                
    }
    }
    
    public static void updateContactBillingAddress(List<Account> newAccList, Map<Id, Account> oldAccMap){
        Set<Id> accIds = new Set<Id>();
        List<Contact> addressUpdate = new List<Contact>();
        if(!newAccList.isEmpty()){
            for(Account acc : newAccList){
            	if(acc.BillingCity != oldAccMap.get(acc.Id).BillingCity){
                    accIds.add(acc.Id);
                }
            }
            for(Contact con : [Select AccountId, Account.Id, Account.BillingCity, MailingCity from Contact where AccountId in : accIds]){
                con.MailingCity = con.Account.BillingCity;
                addressUpdate.add(con);
            }
            if(!addressUpdate.isEmpty()){
                update addressUpdate;
            }
        }
    }
    
    public static void updateShippingCity(List<Account> newAccList, Map<Id, Account> oldAccMap){
        if(!newAccList.isEmpty()){
            for(Account acc : newAccList){
            	if(acc.BillingCity != oldAccMap.get(acc.Id).BillingCity){
                    acc.ShippingCity = acc.BillingCity;
                }
            }    
        }
    }
    
    public static void updateSecondHighestContactAmount(List<Account> newAccList){
        Map<Id, Decimal> conMap = new Map<Id, Decimal>();
        Map<Id, List<Contact>> conMapDemo = new Map<Id, List<Contact>>();
        List<Account> accList = [Select id, name, Total_Amount__c, 
                                 (select Amount__c, AccountId from Contacts order by Amount__c desc) 
                                 from Account where Id in : newAccList];
        for(Account acc : accList){
            if(acc.Contacts.size() > 1 && !conMapDemo.containskey(acc.Id)){
                conMapDemo.put(acc.Id, acc.Contacts);
            }
        }
        system.debug('conMapDemo ==> '+conMapDemo);
        for(Account acc : newAccList){
            if(conMapDemo.containskey(acc.Id)){
                List<Contact> conRec = conMapDemo.get(acc.Id);
                system.debug('Size of Related Contact List ==> '+conRec.size());
                
                if(!conMap.containsKey(conRec.get(1).AccountId) && conRec.size() > 1){
                    conMap.put(conRec.get(1).AccountId, conRec.get(1).Amount__c);
                }
                    
            }
            
        }
        for(Account acc : newAccList){
            if(conMap.containsKey(acc.Id)){
                acc.Total_Amount__c = conMap.get(acc.Id);
            }
        }
        // this code is working fine for Single account record update but has bulfication issue
        /*if(!newAccList.isEmpty()){
            Map<Id, Decimal> conMap = new Map<Id, Decimal>();
            for(Contact con : [Select Id, AccountId, Amount__c, Account.name from Contact where AccountId in : newAccList order by Amount__c desc Offset 1]){
               if(!conMap.containsKey(con.AccountId)){
                    conMap.put(con.AccountId, con.Amount__c);
               }
            }
         for(Account acc : newAccList){
                if(conMap.containsKey(acc.Id)){
                    acc.Total_Amount__c = conMap.get(acc.Id);
                }
            }
        }*/
    }
    
    public static void updateContactsAmount(List<Account> newAccList){
        Map<Id, Decimal> conMap = new Map<Id, Decimal>();
        for(Contact con : [Select ID, AccountId, Amount__c from Contact Where AccountId in : newAccList]){
            if(conMap.containsKey(con.AccountId)){
                conMap.put(con.AccountId, conMap.get(con.AccountId) + con.Amount__c);
            }
            else{
                conMap.put(con.AccountId, con.Amount__c);
            }
        }
        for(Account acc : newAccList){
            if(conMap.containsKey(acc.Id)){
                acc.Total_Opportunities__c = conMap.get(acc.Id);
            }
        }
    }
 }