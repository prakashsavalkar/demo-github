@isTest
public class TestDemoBatchTest {
    @isTest
    public static void batchTest(){
        List<Account> accList = new List<Account>();
        for(Integer i=1; i<=5; i++){
            Account acc = new Account();
            acc.Name = 'TestAccount'+i;
            accList.add(acc);
        }
        insert accList;
        system.debug('accList==========='+accList);
        List<Contact> conList = new List<Contact>();
        for(Integer i=1; i<=5; i++){
            Contact con = new Contact();
            con.LastName = 'TestContact'+i;
            conList.add(con);
        }
        insert conList;
        system.debug('conList==========='+conList);
        test.startTest();
        Database.executeBatch(new TestDemoBatch());
        Database.executeBatch(new TestBatchDemo1());
        test.stopTest();
        Account act = [select id , name from account limit 1];
        system.assertEquals('Batch Apex Demo -TestAccount1', act.Name);
        Contact con = [select id, LastName from contact limit 1];
        system.assertEquals('Batch Updated - TestContact1', con.LastName);
    }
}