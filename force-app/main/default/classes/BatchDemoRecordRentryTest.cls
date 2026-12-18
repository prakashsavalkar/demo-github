@isTest
public class BatchDemoRecordRentryTest {
	@isTest
    public static void batchSubmitMailTest(){
        List<Account> accList = new List<Account>();
        for(Integer i=1; i<=5; i++){
            Account acc = new Account();
            acc.Name = 'TestAccount'+1;
            accList.add(acc);
        }
        insert accList;
        test.startTest();
		Database.executeBatch(new BatchDemoRecordRentry());
        BatchDemoRecordRentry batchJob = new BatchDemoRecordRentry();
        Database.executeBatch(batchJob);
        test.stopTest();
        Account act = [Select id, name, rating, industry from account limit 1];
        system.assertEquals('Hot', act.Rating);
    }
}