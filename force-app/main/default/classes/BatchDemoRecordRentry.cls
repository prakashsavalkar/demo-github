public class BatchDemoRecordRentry implements Database.Batchable<Sobject> {
    public static Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('select id, name from account');
    }
    public void execute(Database.BatchableContext bc, List<Account> accListToupdate){
        List<Account> updateAccount = new List<Account>();
        for(Account acc : accListToupdate){
            acc.rating = 'Hot';
            acc.Industry = 'Agriculture';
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
        List<Messaging.SingleEmailMessage> sendmail = new List<Messaging.SingleEmailMessage>();
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        AsyncApexJob job = [select CreatedDate, Id, JobItemsProcessed, 
                            JobType, MethodName, NumberOfErrors, 
                            Status, TotalJobItems from AsyncApexJob 
                           WHERE Id = :bc.getJobId()];
        List<String> emailaddress = new List<String>();
        emailaddress.add(UserInfo.getUserEmail());
        mail.setToAddresses(emailaddress);
        mail.setPlainTextBody('The Batch Apex job processed'+ job.TotalJobItems+'batches with '+job.NumberOfErrors+'failures'+'Job Item processed are'+job.JobItemsProcessed);
        mail.setSubject('Batch Processing - '+job.Status);
        mail.setSenderDisplayName('Apex Batch Processing');
        sendmail.add(mail);
        Messaging.sendEmail(sendmail);
    }
}