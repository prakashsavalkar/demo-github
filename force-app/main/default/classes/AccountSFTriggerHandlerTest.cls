@isTest
public class AccountSFTriggerHandlerTest {
    @isTest
    private static void accountNoCannotbeNullTest(){
        Account a = new Account();
        a.Name = 'TestAccount';
        Database.SaveResult result = Database.insert(a,false);
        System.assertEquals('Account number cannot be null..!', result.getErrors()[0].getMessage());    
    }
    @isTest
    private static void activeAccountDeleteTest(){
        Account a = new Account();
        a.Name = 'TestAccount';
        a.AccountNumber = '456123789';
        a.Active__c = 'Yes';
        Insert a;
        Database.DeleteResult result = Database.delete(a,false);
        System.assertEquals(+a.Name+' is an active account, hence it cannot be deleted..!', result.getErrors()[0].getMessage());
        
    }
    @isTest
    private static void ratingUpdateTest(){
        Account a = new Account();
        a.Name = 'TestAccount';
        a.AccountNumber = '12345';
        insert a;
        Account acc = [Select name, rating from Account where name = 'TestAccount' LIMIT 1];
        System.assertEquals('Hot', acc.Rating);
    }
    @isTest
    private static void createTaskonAccountCreationTest(){
        Account a = new Account();
        a.Name = 'TestAccount';
        a.AccountNumber = '12345';
        insert a;
        Account acc = [Select name, (Select whatId, subject from Tasks )from Account where name = 'TestAccount' LIMIT 1];
        Task tk = [Select whatId, subject, accountid from Task where account.name = 'TestAccount' LIMIT 1];    
        System.assertnotEquals('call', tk.Subject);
    }
    @isTest
    private static void createOpportunityonAccountCreationTest(){
        Account a = new Account();
        a.Name = 'TestAccount';
        a.AccountNumber = '12345';
        insert a;
        Opportunity op = new Opportunity();
        op.accountid = a.Id;
        op.Name = a.name;
        op.CloseDate = system.today();
        op.StageName = 'Prospecting';
        insert op;
        Opportunity opp = [Select id, name from Opportunity where name = 'TestAccount'];
        System.assertEquals('TestAccount', opp.Name);
    }
 /*   @isTest
    private static void updateAccountAsEligibleTest(){
        Account a = new Account();
        a.Name = 'TestAccount';
        a.AccountNumber = '12345';
        insert a;
        Opportunity op = new Opportunity();
        op.accountid = a.Id;
        op.Name = a.name;
        op.CloseDate = system.today();
        op.StageName = 'Prospecting';
        op.Amount = 10000;
        insert op;
        Opportunity opp1 = [Select id, name, amount from Opportunity where name = 'TestAccount'];
        opp1.Amount = 5000;
        update opp1;
        Account acc = [Select id, name, Eligible__c from Account where name = 'TestAccount'];
        System.assertEquals(true, acc.Eligible__c);
    }*/
    @isTest
    private static void preventDeleteClosedWonOppTest(){
        Account a = new Account();
        a.Name = 'TestAccount';
        a.AccountNumber = '12345';
        insert a;
        Opportunity op = new Opportunity();
        op.accountid = a.Id;
        op.Name = 'OPP 1';
        op.CloseDate = system.today();
        op.StageName = 'Closed Won';
        op.Amount = 1000;
        insert op;
        try{
            system.debug('delete');
            delete a;
        }
        Catch (Exception e){
            system.assert(e.getmessage().contains(+a.Name+' account cannot be deleted because it has related Opportunity whose Stage is Closed Won..!'), true);
            system.debug('Error msg'+e.getMessage());
            
            
        }
    //system.assertEquals(error, true);
       // System.assertNotEquals(+a.Name+' account cannot be deleted because it has related Opportunity whose Stage is Closed Won..!', result.getErrors()[0].getMessage());
    }
    @isTest
    private static void preventDuplicateAccountCreationTest(){
        Account a = new Account();
        a.Name = 'TestAccount';
        a.AccountNumber = '12345';
        insert a;
        Account a2 = new Account();
        a2.Name = 'TestAccount';
        a2.AccountNumber = '456789';
        Database.SaveResult res = Database.insert(a2, false);
        System.assertEquals('Account with name already exists..!', res.getErrors()[0].getMessage());
        }
    }