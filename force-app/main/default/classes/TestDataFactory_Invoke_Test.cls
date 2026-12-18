@isTest
public class TestDataFactory_Invoke_Test {
    @testSetup
    static void methodSetup() {
		List<Account> acc = TestDataFactory.createAccounts(true, 1);
        List<Contact> con = TestDataFactory.createContacts(true, 1);
        List<Opportunity> opp = TestDataFactory.createOpportunity(true, 1);
    }
    @isTest
    public static void AccountCreate_test(){
        Test.startTest();
        TestDataFactory_Invoke.AccountCreate();
        Test.stopTest();
    }
    
    @isTest
    public static void ContactCreate_test(){
        List<Account> acc = [Select Id from Account];
        Test.startTest();
        TestDataFactory_Invoke.ContactCreate(acc[0].Id);
        Test.stopTest();
    }
    
    @isTest
    public static void createOpportunity_test(){
        List<Account> acc = [Select Id from Account];
        Test.startTest();
        TestDataFactory_Invoke.createOpportunity(acc[0].Id);
        Test.stopTest();
    }
    
    @isTest
    public static void createOrder_Test(){
        List<Account> acc = [Select Id from Account];
        List<Contact> con = [Select Id from Contact];
        List<Opportunity> opp = [Select Id from Opportunity];
        Test.StartTest();
        TestDataFactory_Invoke.createOrder(acc[0].Id, con[0].Id, opp[0].Id);
        Test.StopTest();
    }
    
}