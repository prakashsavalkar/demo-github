@isTest
public class TestDataFactory_TestClass {
	@isTest
    public static void createAccounts_Test(){
        test.startTest();
        List<Account> accList = TestDataFactory.createAccounts(true, 3);
        test.stopTest();
    }
    
    @isTest
    public static void createContacts_Test(){
        test.startTest();
        List<Contact> conList = TestDataFactory.createContacts(true, 3);
        system.debug('conList :::::: '+conList);
        test.stopTest();
    }
    
    @isTest
    public static void createOpportunity_Test(){
        test.startTest();
        List<Opportunity> oppList = TestDataFactory.createOpportunity(true, 3);
        system.debug('oppList :::::: '+oppList);
        test.stopTest();
    }
    
    @isTest
    public static void createRelatedContacts_Test(){
        List<Account> accList = TestDataFactory.createAccounts(true, 1);
        test.startTest();
		List<Contact> conList = TestDataFactory.createRelatedContacts(accList[0].Id);
        test.stopTest();
    }
    
    @isTest
    public static void createRelatedOpportunity_Test(){
        List<Account> accList = TestDataFactory.createAccounts(true, 1);
        test.startTest();
		List<Opportunity> oppList = TestDataFactory.createRelatedOpportunity(accList[0].Id);
        test.stopTest();
    }
}