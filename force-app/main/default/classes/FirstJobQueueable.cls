public class FirstJobQueueable implements Queueable {
    public void execute(QueueableContext context) {
        List<Lead> ls = [select id, name from lead where name like 'bulk%'];
        system.debug('List of lead to delete--'+ls);
        delete ls;
        if(!Test.isRunningTest()){
            System.enqueueJob(new SecondJobQueueable());
        }
    }
}