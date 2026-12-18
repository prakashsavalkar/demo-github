public class accountController {

    @AuraEnabled (cacheable = true)
    public static List<Account> fetchAccounts(){
    List<Account> accList = [select Id, Name, Type, Industry, Rating, AnnualRevenue from Account];
    return accList;
   }
}