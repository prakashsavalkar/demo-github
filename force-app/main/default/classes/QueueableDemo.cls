public class QueueableDemo implements Queueable{
    public void execute(QueueableContext context){
        for(integer i=1; i<=105; i++){
        List<Account> acc = [select id from Account];
            system.debug('SOQL Query '+i);
            }
    }
    
}