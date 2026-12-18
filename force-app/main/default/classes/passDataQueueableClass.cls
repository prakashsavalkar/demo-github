public class passDataQueueableClass implements Queueable {
    //This is a public variable that holds the list of Account records.
    public List<Account> accList;
    
    //default constructor
    public passDataQueueableClass(){
        
    }
    
    //parameterized constructor
    public passDataQueueableClass(List<Account> accList){  
        this.accList = accList;
    }
    
    List<Account> accUpdate = new List<Account>();    
    public void execute(QueueableContext qc){
        if(!System.isBatch()){
            system.debug('System.isBatch()'+System.isBatch());
            for(Account acc : accList){
                acc.name = acc.name + ' Queueable Updated';
                accUpdate.add(acc);
            }
            update accUpdate;
        }
    }
}