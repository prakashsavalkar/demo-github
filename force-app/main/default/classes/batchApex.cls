public class batchApex implements Database.Batchable<sObject>{
    public Database.QueryLocator start(Database.BatchableContext bc){
        system.debug('Inside Start Method');
        String query = 'Select id, name from Account'; 
        return Database.getQueryLocator(query);
    }
    public void execute(Database.BatchableContext bc, List<Account> accList){
        system.debug('Inside Execute Method');
    }
    public void finish(Database.BatchableContext bc){
        system.debug('Inside Finish Method');
    }
}