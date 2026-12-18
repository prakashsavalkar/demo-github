public class TestDataFactory {
    public Static List<Account> createAccounts(Boolean toCreate, Integer count){
        List<Account> createAccounts = new List<Account>();
        if(toCreate && count != null){
            integer i = 1;
            while(i <= count){
                Account acc = new Account();
                acc.Name =  'Demo Account '+i;
                acc.Phone = '89835317'+ i; 
                createAccounts.add(acc);
                i++; 
            }
            if(!createAccounts.isEmpty()){
                try{
                    insert createAccounts;          
                }
                catch(DMLException e){
                    System.debug('Failed to insert Account Record ==> '+e.getMessage());
                }
            }
        }
        return createAccounts;
    }
    
    public static List<Contact> createContacts(Boolean toCreate, Integer count){
        List<Contact> createContacts = new List<Contact>();
        if(toCreate && count != null){
            integer i = 1;
            while(i<= count){
                Contact con = new Contact();
                con.LastName =  'Test Contact '+i;
                con.Phone = '96895385'+i; 
                con.Email = 'test@factory' + i +'.com';
                createContacts.add(con);
                i++;
            }
            if(!createContacts.isEmpty()){
                try{
                    insert createContacts;
                }
                catch(DMLException e){
                    System.debug('Failed to insert Contact Record ==> '+e.getMessage());
                }
            }
        }
        return createContacts;
    }
    
    public static List<Contact> createRelatedContacts(Id accountID){
        List<Contact> createContacts = new List<Contact>();
        if(accountID != null){
            	Contact con = new Contact();
                con.LastName =  'Test Contact';
            	con.accountId = accountID;
                con.Phone = '96895385'; 
                con.Email = 'test@factory.com';
                createContacts.add(con);
            
            if(!createContacts.isEmpty()){
                try{
                    insert createContacts;
                }
                catch(DMLException e){
                    System.debug('Failed to insert Contact Record ==> '+e.getMessage());
                }
            }
        }
        return createContacts;
    }
    
    public static List<Opportunity> createOpportunity(Boolean toCreate, Integer count){
        List<Opportunity> createOpportunities = new List<Opportunity>();
        if(toCreate && count != null){
            integer i = 1;
            while(i<= count){
                Opportunity opp = new Opportunity();
                opp.Name =  'Test Opportunity '+i;
                opp.CloseDate = System.Today() + i; 
                opp.StageName = 'Prospecting';
                opp.Amount = 500;
                opp.RecordStatus__c = 'Won';
                createOpportunities.add(opp);
                i++;
            }
            if(!createOpportunities.isEmpty()){
                try{
                    insert createOpportunities;
                }
                catch(DMLException e){
                    System.debug('Failed to insert Opportunity Record ==> '+e.getMessage());
                }
            }
        }
        return createOpportunities;
    }
    
    public static List<Opportunity> createRelatedOpportunity(Id accountId){
        List<Opportunity> createOpportunities = new List<Opportunity>();
        if(accountID != null){
            	Opportunity opp = new Opportunity();
                opp.Name =  'Test Opportunity';
            	opp.AccountId = accountId;
                opp.CloseDate = System.Today(); 
                opp.StageName = 'Prospecting';
            	opp.RecordStatus__c = 'Won';
                opp.Amount = 500;
                createOpportunities.add(opp);
                if(!createOpportunities.isEmpty()){
                try{
                    insert createOpportunities;
                }
                catch(DMLException e){
                    System.debug('Failed to insert Opportunity Record ==> '+e.getMessage());
                }
            }
        }
        return createOpportunities;
    }
}