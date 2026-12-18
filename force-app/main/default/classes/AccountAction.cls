public class AccountAction {
	@InvocableMethod
    public static List<String> returnAccountName (List<ID> ids){
       List<String> accountnames =  new List<String>();
        List<Account> accounts = [select id, name from Account where id = :ids];
        for(Account account : accounts)
        {
            accountnames.add(account.name);
        }
        return accountnames;
    }
}