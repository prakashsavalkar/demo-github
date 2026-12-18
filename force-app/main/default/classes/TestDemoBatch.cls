public class TestDemoBatch implements Database.Batchable<SObject>, database.stateful {
    List<Account> accids = new List<Account>();
    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator('Select id, name FROM Account');
    }
    public void execute(Database.BatchableContext bc, List<Account> subListToUpdateAccount) {
        for(Account acc : subListToUpdateAccount){
            acc.Name = 'Batch Apex Demo -'+acc.Name;
        }
        update subListToUpdateAccount;
    }
    public void finish(Database.BatchableContext bc) {
        system.debug('@@@@@ Apex Job For Account Update Successfully completed..!');
        if(!test.isRunningTest()){
            Database.executebatch(new TestBatchDemo1());
        }
    }
}