public class SecondJobQueueable implements Queueable {
    public void execute(QueueableContext qcntx) {
     List<Account> acc = [Select id, name from account where name like 'Account%'];
        delete acc;
    }
}