public class mailToContacts {
    public Id[] recordId { get; set; }
    public PageReference executeBatch(){
        
        SendEmailToSelectedContacts send = new SendEmailToSelectedContacts();
        Database.executeBatch(send);
        system.debug('Inside executeBatch() method >>>>>>>>>>>>');
        return null;
        
    }
}