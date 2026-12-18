@isTest
public class UpdateAccountsTest {
	@isTest
    public static void testUpdateAccount(){
        Account acc = new Account();
        acc.Name = 'Test Account';
        acc.Active__c = 'No';
        acc.Rating = 'Cold';
        insert acc;
        
        Contact con = new Contact();
        con.Accountid = acc.id;
        con.FirstName = 'Test';
        con.LastName = 'Test';
        insert con;
        
        UpdateAccounts.updateAccount();
        Account updateAcc = [select Id, active__C, Rating from Account where id =: acc.id];
        system.assertEquals('Hot', updateAcc.Rating);
    }
}