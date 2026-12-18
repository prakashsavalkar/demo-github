@RestResource(urlMapping='/api/CustomerQuote/*')
global class ML_Customer_webservices {
    @HttpPost
    global static void doPost(String email, String partnumber, String keyword, String description, String originalMessage) {
        /* Creating a Quote Start*/
        //Get Accountis and Contact on the basis of email recieved in request body
        Integer atIndex = email.indexOf('@');
        String emailPattern = '%'+ email.substring(atIndex) +'%';
        System.debug('emailPattern: ' + emailPattern);
        Set<Id> accountIds = new Set<Id>();
        List<Contact> existing_quote_contact = [Select Id, AccountId, Email from Contact where email like : emailPattern];
        if(existing_quote_contact.size() > 0){
            for(Contact con : existing_quote_contact){
                if(con.AccountId != null){
                    accountIds.add(con.AccountId);
                }
            }    
        }
        else{
			            
        }
        //if email pattern matches and Contact email and sender email is exactly matched then create a quote with related Opportunity for that account 
        //and also relate the contact. 
        // 
    }        
}