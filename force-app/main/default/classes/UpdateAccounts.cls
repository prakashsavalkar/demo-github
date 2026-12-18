public class UpdateAccounts {
    public static void updateAccount()
    {
        List<Account> accToBeUpdated = new List<Account>();
        Set<Id> accIdSet = new Set<Id>();
        for(Contact con : [SELECT id, Account.Id from contact where name like '%Test%' AND Account.id != null])
        {
            if(!accIdSet.contains(con.Account.id))
            {
            Account acc = new Account();
                acc.Id = con.Account.id;
                acc.Active__c = 'Yes';
                acc.Rating = 'Hot';
                accToBeUpdated.add(acc);
                accIdSet.add(con.Account.Id);
            }
        }
        if(!accToBeUpdated.isEmpty())
            update accToBeUpdated;
    }
}