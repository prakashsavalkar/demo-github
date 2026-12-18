trigger PracticeContact on Contact (after insert, after delete) {
    //Rollup for Total Contacts
    if(Trigger.isAfter && Trigger.isInsert){
        Set<Id> conIds = new Set<Id>();
        for(Contact con : Trigger.New){
            conIds.add(con.AccountId);
        }
        List<Account> accList = new List<Account>();
        for(Account acc : [Select id, Total_Contacts__c, (select id from Contacts) from account where Id in : conIds]){
            acc.Total_Contacts__c = acc.Contacts.size();
            accList.add(acc);
        }
        if(!accList.isEmpty())
            update accList;
    }
    //Rollup for Total Contacts Amounts
    if(Trigger.isAfter && Trigger.isInsert){
        Set<Id> conIds = new Set<Id>();
        for(Contact con : Trigger.New){
            conIds.add(con.AccountId);
        }
        List<Account> accList = new List<Account>();
        Decimal total = 0;
        for(Account acc : [Select id, Total_Contacts__c, Total_Amount__c, (select id, Amount__c from Contacts) from account where Id in : conIds]){
            for(Contact conn : acc.Contacts){
                total = total + conn.Amount__c;
            }
            acc.Total_Amount__c = total;
            accList.add(acc); 
        }
        if(!accList.isEmpty())
            update accList;
    }
    //Rollup for Total Contacts when contact is Deleted
    if(Trigger.isAfter && Trigger.isDelete){
        Set<Id> conIds = new Set<Id>();
        for(Contact con : Trigger.Old){
            conIds.add(con.AccountId);
        }
        List<Account> accList = new List<Account>();
        for(Account acc : [Select id, Total_Contacts__c,(select id from Contacts) from account where Id in : conIds]){
            acc.Total_Contacts__c = acc.Contacts.size();
            accList.add(acc);
        }
        if(!accList.isEmpty())
            update accList;
    }
    //Rollup for Total Contacts Amounts when contact is Deleted
      if(Trigger.isAfter && Trigger.isDelete){
        Set<Id> conIds = new Set<Id>();
        for(Contact con : Trigger.old){
            conIds.add(con.AccountId);
        }
        List<Account> accList = new List<Account>();
        Decimal total = 0;
        for(Account acc : [Select id, Total_Contacts__c, Total_Amount__c, (select id, Amount__c from Contacts) from account where Id in : conIds]){
            for(Contact conn : acc.Contacts){
                total = total + conn.Amount__c;  
            }
            acc.Total_Amount__c = total;
            accList.add(acc);
        }
        if(!accList.isEmpty())
            update accList;
    }
}