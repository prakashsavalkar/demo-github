public class BatchRemovePrefixName implements Database.Batchable<Sobject> {
	public static Database.QueryLocator start(Database.BatchableContext bc){
        string key = '%Batch Apex Demo -Batch Updated -%';
        return Database.getQueryLocator('select id, name from account where name like :key');
    }
    public void execute(Database.BatchableContext bc, List<Account> accListToupdate){
        List<Account> updateAccount = new List<Account>();
        for(Account acc : accListToupdate){
            acc.Name = acc.Name.removeStart('Batch Apex Demo -Batch Updated -');
            updateAccount.add(acc);
        }
       	Database.SaveResult[] res = Database.update(updateAccount, false);
        for(Database.SaveResult result : res ){
            if(result.isSuccess()){
                System.debug('Successfully updated Account : '+result.getId());
            }
            else{
                for(Database.Error err : result.getErrors()){
                    system.debug('The following Error has occured..!');
                    system.debug(err.statuscode+' : '+err.getMessage());
                    system.debug('Account field that affected this error'+err.getFields());
                }
            }
        }
        }
    public static void finish(Database.BatchableContext bc) {
        }
}