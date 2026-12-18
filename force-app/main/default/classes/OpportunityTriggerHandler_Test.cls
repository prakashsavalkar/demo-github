@isTest
public class OpportunityTriggerHandler_Test {
	@isTest    
    public static void updateAccountStageStatus_Test(){
        List<Account> accList = TestDataFactory.createAccounts(true, 1);
		List<Opportunity> oppList = new List<Opportunity>();
        
        Opportunity opp = new Opportunity();
        opp.AccountId = accList[0].Id;
        opp.Name = 'Opp Test data 0';             
        opp.Stagename = 'Prospecting';
        opp.CloseDate = System.Today()+1;
        opp.RecordStatus__c = 'Won';
        opp.Amount = 50;
        oppList.add(opp);
        
      Opportunity opp3 = new Opportunity();
        opp3.AccountId = accList[0].Id;
        opp3.Name = 'Opp Test data 1';             
        opp3.Stagename = 'Prospecting';
        opp3.CloseDate = System.Today()+1;
        opp3.RecordStatus__c = 'Lost';
        opp3.Amount = 50;
        oppList.add(opp3);
        
      Opportunity opp1 = new Opportunity();
        opp1.AccountId = accList[0].Id;
        opp1.Name = 'Opp Test data 1';             
        opp1.Stagename = 'Prospecting';
        opp1.CloseDate = System.Today()+1;
        opp1.RecordStatus__c = 'Won';
        opp1.Amount = 50;
        oppList.add(opp1);
        
        System.debug('oppList =====> '+oppList);
        test.StartTest();
        insert oppList;
        test.StopTest();
        
        List<Account> acct = [Select id, RecordStatus__c from Account where Id in: accList];
        system.debug('acct ====> '+acct);
        system.assertEquals('Won', acct.get(0).RecordStatus__c);
        system.debug('acct.get(0).RecordStatus__c ===> '+acct.get(0).RecordStatus__c);
    }
    
    @isTest    
    public static void updateAccountStageStatusDelete_Test(){
        List<Account> accList = TestDataFactory.createAccounts(true, 1);
    	TestDataFactory.createRelatedOpportunity(accList[0].Id);
        List<Opportunity> oppList = [Select Id from Opportunity where AccountId in: accList];
        test.StartTest();
        delete oppList;
        test.StopTest();
        List<Opportunity> oppList1 = [Select Id from Opportunity where AccountId in: accList];
        system.assertEquals(0, oppList1.size());
    }
}