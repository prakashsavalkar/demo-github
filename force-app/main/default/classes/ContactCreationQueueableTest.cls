@isTest
public class ContactCreationQueueableTest {
    @Testsetup
    public static void testSetup(){
        List<Account> accList = new List<Account>();  
        Account acc = new Account();
        acc.name = 'TestAccount';
        accList.add(acc); 
        insert accList;
    }
    @isTest
    public static void QueuableClassTest(){
        list<Account> act = [Select id, name from Account limit 1];
        Test.startTest();
      	system.enqueueJob(new ContactCreationQueueable(act));
        Test.stopTest();
        contact con = [Select id, name from contact where account.name = :'TestAccount' limit 1];
        Account actt = [Select id, name from Account limit 1];
        system.assertEquals(actt.name, con.Name);
    }
}