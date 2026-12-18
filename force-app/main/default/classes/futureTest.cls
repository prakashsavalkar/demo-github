@isTest
public class futureTest {
    @isTest
    public static void countCaseBasedOnOriginTest(){
        List<Account> accList = new List<Account>();
        for(Integer i=1; i<=5; i++){
            Account acc = new Account();
            acc.name = 'TestAccount'+i;
            accList.add(acc);
        }
        insert accList;
        Account ac = [select id from account where name = 'TestAccount1' limit 1];
        Case ca = new Case();
        ca.AccountId = ac.Id;
        ca.Origin = 'Web';
        insert ca;
        Case ca1 = new Case();
        ca1.AccountId = ac.Id;
        ca1.Origin = 'Phone';
        insert ca1;
        Case ca2 = new Case();
        ca2.AccountId = ac.Id;
        ca2.Origin = 'Email';
        insert ca2;
        Case ca3 = new Case();
        ca3.AccountId = ac.Id;
        ca3.Origin = 'Web';
        insert ca3;
        List<Id> accIds = new List<Id>();
        for(Account act : [Select id, name from Account]){
            accIds.add(act.Id);
        }
        test.startTest();
        FutureMethodDemo.countCaseBasedOnOrigin(accIds);
        test.stopTest();
        Account acc = [select id, Case_Through_Email__c, Case_Through_Phone__c, Case_Through_Web__c from Account where name = 'TestAccount1'];
        system.assertEquals(2, acc.Case_Through_Web__c);
        system.assertEquals(1, acc.Case_Through_Phone__c);
        system.assertEquals(1, acc.Case_Through_Email__c);
    }
}