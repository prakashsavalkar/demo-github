@isTest
public class OpportunitySFTriggerHandlerTest 
{
    	@TestSetup 
    	private static void setup(){
		List<Account> accList = new List<Account>(); 
        for(Integer i=1; i<=5; i++){
           Account acc = new Account();
           acc.Name = 'TestAccount'+i;
           accList.add(acc);
        }
        insert accList;
       	Account acc = [Select id from Account WHERE Name = 'TestAccount1'];
            List<Opportunity> oppList = new List<Opportunity>();
            for(Integer i=1; i<=2; i++){
            Opportunity op = new Opportunity();
            op.AccountId = acc.Id;
        	op.Name = 'Opportunity'+i;
            op.CloseDate = system.today();
            op.StageName = 'Prospecting';
            op.Amount = 900;
            oppList.add(op);
        }
        insert oppList;
    }
	@isTest
    private static void squareRootOppAmmountTest()
    {
      /* List<Opportunity> oppList = new List<Opportunity>();					//Create Opportunity Records
        for(Integer i=1;i<=2;i++)
        {
            Opportunity op = new Opportunity();
            op.Name = 'Test Class Opportunity';
            op.CloseDate = system.today();
            op.StageName = 'Prospecting';
            op.Amount = 81;    
            oppList.add(op);  
        }
            Test.startTest();	
            insert oppList;														//Insert Opportunity Records
            test.stopTest(); */
            
            Opportunity opp  = [Select id, Sqrt_Amount__c from opportunity where name =:'Opportunity1' Limit 1]; //Query insert Opportunity Records
            System.assertEquals(30, opp.Sqrt_Amount__c);												   //					
    }
    @isTest
    private static void updateAccountRatingTest()
    {	
        Opportunity opp1 = [SELECT id, name, stagename FROM Opportunity WHERE Name = 'Opportunity1'];
        opp1.StageName = 'Closed Won';
        Test.startTest();
        Update opp1;
       	Test.stopTest();
        Account updated = [select id, Rating from Account where name ='TestAccount1'];
        System.assertEquals('Hot',updated.Rating);
    }
    @isTest
    private static void countOfChildOpportunitiesTest(){
       List<Account> accList = new List<Account>(); 
       List<Opportunity> oppList = new List<Opportunity>(); 
       for(Integer i=1;i<=2;i++){
           Account acc = new Account();
           acc.Name = 'Test Account'+i;
           accList.add(acc);
           }
        Test.startTest();
        insert accList;
        for(Account acc : accList){
            for(Integer i=1; i<=5; i++){
                Opportunity op = new Opportunity();
                op.AccountId = acc.Id;
                op.Name = 'Opportunity'+i;
                op.CloseDate = system.today();
                op.StageName = 'Prospecting';
                op.Amount = 25+i;
                oppList.add(op);
              }
          }
        insert oppList;
       	delete oppList[2];
        Test.stopTest();
        List<Account> updated = [Select id, Related_Opportunities__c from Account where Id =: accList[0].id];
        System.assertEquals(4, updated[0].Related_Opportunities__c);
    }
    @isTest
    private static void TotalOfChildOpportunitiesAmountTest(){
    	 
        Account updated = [Select id, Total_Opportunity_Amount__c from Account where name =: 'TestAccount1'];
        System.assertEquals(1800, updated.Total_Opportunity_Amount__c);
    }
    @isTest
    private static void preventOpportunityCreationTest()
    {
            Account act = [Select id, name from account where name = 'TestAccount1'];
            List<Opportunity> updateopp = new List<Opportunity>();
            for(Integer i=1; i<=1; i++){
            Opportunity op1 = new Opportunity();    
            op1.AccountId = act.Id;
            op1.Name = 'Opportunity'+i;
            op1.CloseDate = system.today();
            op1.StageName = 'Closed Won';
            updateopp.add(op1);
            }
        try{
        	insert updateopp;
			}
        catch(Exception e)
        {
            System.debug('The following exception has occurred: ' + e.getMessage());
			}
    }
    
}