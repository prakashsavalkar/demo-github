@isTest
public class FirstJobQueueableTest {
    @isTest
    static void  deleteLeadTest(){
        List<Lead> mylead = new List<Lead>();
        for(Integer i=1; i<=10; i++){
            Lead ld = new Lead();
            ld.LastName = 'BulkLead'+i;
            ld.Company = 'ABC Co-orperation';
            ld.Status = 'Working - Contacted';
            mylead.add(ld);
        }
        insert mylead;
        List<Account> accList = new List<Account>();
        for(integer i=10; i<=10; i++){
            Account acc = new Account();
            acc.Name = 'Account'+i;
            accList.add(acc);
        }
        insert accList;
        test.startTest();
        system.enqueueJob(new FirstJobQueueable());
        test.stopTest();
        List<Lead> ls = [select id, name from Lead where name like 'bulk%'];
        system.assertEquals(0, ls.size());
       // List<Account> act = [select id, name from account where name like 'Account%'];
        //system.assertEquals(0, act.size());
    }
    
}