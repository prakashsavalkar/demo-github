public with sharing class createAccountController {
  @AuraEnabled
  public static void saveAccountRecord(String Name, String Phone, String Industry){
    try {
        Account ac = new Account();
        ac.Name =Name;
        ac.Phone =Phone;
        ac.Industry =Industry;
        ac.AccountNumber ='456789';
        System.debug('value in ac is : '+ac);
        insert ac;
        } 
    catch (Exception ex) {
        throw new AuraHandledException(ex.getMessage());
    }
  }
}