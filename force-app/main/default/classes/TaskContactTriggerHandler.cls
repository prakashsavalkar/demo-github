public class TaskContactTriggerHandler {
/*    public static void doBeforeInsert(List<Contact> newConList){
        preventDuplicateContact(newConList);
    }
    
    public static void preventDuplicateContact(List<Contact> newConList){
        Set<String> emailSet = new Set<String>();
        Set<String> phoneSet = new Set<String>();
        for(Contact con : newConList){
            emailSet.add(con.Email);
            phoneSet.add(con.Phone);
        }
        List<Contact> contactList1 = [select id, phone, email from contact where email in: emailSet or Phone in: emailSet];
        
            for(Contact cont : newConList){
        		if(contactList1.size()>0){
                cont.email.addError('Duplicate Contact found. Use Existing Contact.');
                cont.phone.addError('Duplicate Contact found. Use Existing Contact.');    
            }
           }     
        
        
    }*/
}