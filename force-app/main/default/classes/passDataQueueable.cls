public class passDataQueueable {
    public static void getAccounts(Set<Id> accNew){
        List<Account> accList = [Select id, name from Account where id in: accNew];
        system.enqueuejob(new passDataQueueableClass(accList));   
    }
}