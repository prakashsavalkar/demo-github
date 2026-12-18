public class TaskAccountTriggerHandler {
    public static void doBeforeInsert(List<Account> newAccList){
        updateAccountShippingAddress(newAccList);
    }
    
    public static void updateAccountShippingAddress(List<Account> newAccList){
        for(Account acc : newAccList){
               acc.ShippingStreet = acc.BillingStreet;
               acc.ShippingCity = acc.BillingCity;
               acc.ShippingState = acc.BillingState;
               acc.ShippingPostalCode = acc.BillingPostalCode;
               acc.ShippingCountry = acc.BillingCountry;
        }
    }
}