public class ContactCreationQueueable implements Queueable{
    
    private List<Account> accListToCreateContact;
    public ContactCreationQueueable(List<Account> expectingAccountsFromTrigger){
        this.accListToCreateContact = expectingAccountsFromTrigger;
    }
    public void execute(QueueableContext context){
        List<Contact> conList = new List<Contact>();
        for(Account acc : accListToCreateContact){
            Contact con = new Contact();
            con.LastName = acc.Name;
            con.AccountId = acc.Id;
            conList.add(con);
        }
        if(!conList.isEmpty()){
            insert conList;            
        }
    }
}