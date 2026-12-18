public class TestBatchDemo1 implements Database.Batchable<Sobject>{
    public static Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('Select id, lastname FROM Contact');
    }
    public void execute(Database.BatchableContext bc, List<Contact> subListToUpdateContact){
        for(Contact con : subListToUpdateContact){
            con.lastname = 'Batch Updated - '+con.lastname;
        }
        update subListToUpdateContact;
    }
    public void finish(Database.BatchableContext bc){
        System.debug('Batch Apex TestBatchDemo1 execution is completed..!');
    }
}