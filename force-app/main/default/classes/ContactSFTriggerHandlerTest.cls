@isTest
public class ContactSFTriggerHandlerTest {
  /*  @TestSetup
    private static void setup(){
        List<Account> accounts = new List<Account>();
        for(Integer i=1; i<=5; i++){
            Account acc = new Account();
            acc.Name = 'Account'+i;
            accounts.add(acc);
        }
        insert accounts;
        Account a = [Select Id from account where name ='Account1'];
        List<Contact> contacts = new List<Contact>();
        for(Integer i=1; i<=3; i++){
        Contact con = new Contact();
            con.AccountId = a.Id;
            con.LastName = 'ContactName'+i;
            contacts.add(con);
        }
        insert contacts;
    } */
    
    @isTest
    public static void updateAccountBillingCityTest(){
        
            Account acc = new Account();
            acc.Name = 'Account';
            insert acc;
        	Contact con = new Contact();
        	con.lastName = 'Contact';
        	con.AccountId = acc.Id;
        	insert con;
        
        Contact cc = [Select mailingcity from contact where name = 'Contact'];
        cc.MailingCity = 'Indore';
        test.startTest();
        update cc;
        test.stopTest();    
        Account a = [select name, billingcity from account where name = 'Account'];
        system.assertEquals('Indore', a.BillingCity);
    }
    @isTest
    public static void updateTotalContactsTest(){
        
            Account acc = new Account();
            acc.Name = 'Account';
            test.startTest();    
            insert acc;
            
        for(Integer i=1; i<=4; i++){
        	Contact con = new Contact();
        	con.lastName = 'Contact'+i;
        	con.AccountId = acc.Id;
        	insert con;
        	}
        Contact ccc = [Select name from contact where name = 'Contact2'];
        ccc.Department='IT';
        update ccc;
        Contact cc = [Select name from contact where name = 'Contact1'];
        delete cc;
        Contact c1 = [Select name from contact where name = 'Contact1' ALL ROWS];
        undelete c1;
        test.stopTest();    
        Account a = [select name, Total_Contacts__c from account where name = 'Account'];
        system.assertEquals(4, a.Total_Contacts__c);
       
    }
}