@isTest
public class SecondJobQueueableTest {
	@isTest
    static void  deleteLeadTest(){
        List<Account> accList = new List<Account>();
        for(integer i=10; i<=10; i++){
            Account acc = new Account();
            acc.Name = 'Account'+i;
            accList.add(acc);
        }
        insert accList;
        test.startTest();
        system.enqueueJob(new SecondJobQueueable());
        test.stopTest();
        List<Account> act = [select id, name from account where name like 'Account%'];
        system.assertEquals(0, act.size());
    }
}