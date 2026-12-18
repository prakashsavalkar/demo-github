trigger DemoContactTrigger on Contact (after update) {
  /*  if(Trigger.isAfter && Trigger.isUpdate){
        Set<Id> accids = new Set<Id>();
        System.debug('Debug 1 for Set values------------>'+accids);
        Map<Id, String> conMap = new Map<Id, String>();
        System.debug('Debug 1 for ConMap values------------>'+conMap);
        for(Contact con : Trigger.new){
            if(con.mailingcity != null && con.mailingcity != Trigger.oldMap.get(con.id).mailingcity){
                system.debug('Contacts old mailing city------------->'+Trigger.oldMap.get(con.id).mailingcity);
                accids.add(con.AccountId);
                System.debug('Ids of contacts whose city got updated------------>'+accids);
        }
    }
    List<Contact> conList = [Select id, mailingcity, accountid from contact where accountid = :accids];
    System.debug('conList values Details of contact whose city was updated------------>'+conMap);    
    for(Contact con : conList){
        if(con.accountid!=null){
            conMap.put(con.accountid,con.mailingcity);
            System.debug('Created a map of accountid and mailing city which was changed------------>'+conMap);
        }
    }
    List<Account> accList = [Select id, billingcity from account where id =:conMap.keyset()];
    List<Account> updateAccount = new List<Account>();
    for(Account acc : accList){
        acc.billingcity = conMap.get(acc.id);
        updateAccount.add(acc);
        System.debug('Billing city to update------------>'+updateAccount);
    }
    update updateAccount;
    } */
}