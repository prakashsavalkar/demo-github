public class leadQueueable implements Queueable{
    public Set<Id> Ids;
    public leadQueueable(Set<Id> Ids){
        this.Ids = Ids;
    }
    public void execute(QueueableContext qc){
        Set<Id> accIds = new Set<Id>();
        List<Account> accList = new List<Account>();
        List<Lead> ld = [Select id, ConvertedAccountId from Lead where Id in :Ids];
        for(Lead led : ld){
            accIds.add(led.ConvertedAccountId);
        }
        system.debug('accIds ===> '+accIds);        
        for(Account acc : [Select id, name from Account where id in: accIds]){
            acc.Name = acc.Name+' Queuqable Name';
            accList.add(acc);
        }
        System.debug('Queueable accList ==> '+accList);
        insert accList;
        
    }
}