public class TransactionHandler {
   public static void doAfterInsert(List<Transaction__c> newTransaction){
        updateCustomer(newTransaction);
    }
    
    public static void updateCustomer(List<Transaction__c> newTransaction){
        Map<Id, Transaction__c> customerIds = new Map<Id, Transaction__c>();
        for(Transaction__c trans : newTransaction){
            if(trans.Customer1__c != null && trans.Transaction_Type__c != null && trans.Amount__c != null){
                customerIds.put(trans.Customer1__c, trans);
            }
               }
               
               List<Customer__c> customerList = new List<Customer__c>();
               for(Customer__c customer : [Select Id, Balance__c from Customer__c where Id in : customerIds.keySet()]){
                   if(customerIds.get(customer.Id).Transaction_Type__c == 'Deposit'){
                       customer.Balance__c += customerIds.get(customer.Id).Amount__c;
                   }
                   else{
                       customer.Balance__c -= customerIds.get(customer.Id).Amount__c;
                   }
                   customerList.add(customer);
               }
               
               if(!customerList.isEmpty()){
                   update customerList;
               }
	}
}