public class DemoClassFutureMethod {
    @future
    public static void updateAccountAfterInsert(Set<Id> accountIds){
        System.debug('Inside Future Method for updating Related_Contact__c');
        List<Account> accountList = new List<Account>();
        for(Account acc : [Select Id, Name, Related_Contact__c from Account where Id IN: accountIds]){
            acc.Related_Contact__c = true;
            accountList.add(acc);
        }
        System.debug('accountList which updated Related_Contact__c ===> '+accountList.size());
        if(!accountList.isEmpty()){
            update accountList;
        }
    }
}