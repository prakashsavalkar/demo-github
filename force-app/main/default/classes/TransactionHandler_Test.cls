@isTest
public class TransactionHandler_Test {
    @testSetup
    public static void createData(){
        List<Customer__c> custList = new List<Customer__c>();
        for(integer i = 1; i<=3; i++){
            Customer__c cust = new Customer__c();
            cust.Name = 'Test Customer '+ i;
            custList.add(cust);	    
        }
        insert custList;
    }
    
    @isTest
    public static void updateCustomer_Test(){
        List<Transaction__c> transList = new List<Transaction__c>();
        List<Transaction__c> transList1 = new List<Transaction__c>();
 		List<Customer__c> custList = [Select Id from Customer__c];
        for(Customer__c custe : custList){
            Transaction__c trans = new Transaction__c();
            trans.Customer1__c = custe.Id;
            trans.Transaction_Type__c = 'Deposit';
            trans.Amount__c = 1000;
            transList.add(trans);
            Transaction__c trans1= new Transaction__c();
            trans1.Customer1__c = custe.Id;
            trans1.Transaction_Type__c = 'Withdraw';
            trans1.Amount__c = 500;
            transList1.add(trans1);
        }
        Test.startTest();
        insert transList;
        insert transList1;
        Test.stopTest();
        
        List<Customer__c> customerList = [Select Id, Balance__c from Customer__c];
        system.assertEquals(500, customerList[0].Balance__c);
    }
}