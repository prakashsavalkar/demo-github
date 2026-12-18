public class secondHighest {
    public static void updatesSecondHighest()
    {
        Map<ID, Account> ContactsMap = new Map<ID, Account>([Select Id, (Select AccountId, LastName, Amount__c from Contacts) from Account where Id in ('0012w00001xuSnzAAE','0012w00001xuSo0AAE')]);
        System.debug('ContactsMap ===> '+ContactsMap);
        for(Id conId : ContactsMap.keySet()){
			//System.Debug('Contact Amount ==> '+ContactsMap.get(conId).Amount__c + ' Contact AccountId ==> '+ContactsMap.get(conId).AccountId);            
        }
    }
}

/*
Map<ID, Contact> ContactsMap = new Map<ID, Contact>([Select AccountId, LastName, Amount__c from Contact where AccountId in ('0012w00001xuSnzAAE','0012w00001xuSo0AAE')]);
        System.debug('ContactsMap ===> '+ContactsMap);
        for(Id conId : ContactsMap.keySet()){
			System.Debug('Contact Amount ==> '+ContactsMap.get(conId).Amount__c + ' Contact AccountId ==> '+ContactsMap.get(conId).AccountId);            
        }
*/