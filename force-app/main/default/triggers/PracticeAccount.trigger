trigger PracticeAccount on Account (before insert, after insert, before delete, before update, after update) {
   /* if(Trigger.isBefore && Trigger.isInsert){
        for(Account acc : Trigger.new){
            if(acc.Rating == null){
                acc.addError('Account Rating cannot be null...!');
            }
        }
    }*/
    if(Trigger.isAfter && Trigger.isInsert){
        List<Contact> conList = new List<Contact>();
        for(Account acc : Trigger.new){
            Contact con = new Contact();
            con.LastName = acc.Name;
            con.AccountId = acc.Id;
            con.Phone = acc.Phone;
            con.Amount__c = 50;
            conList.add(con);
        }
        if(!conList.isEmpty()){
            insert conList;
        }
    }
    if(Trigger.isBefore && Trigger.isDelete){
        Set<Id> Ids = new Set<Id>();
        for(Account act : Trigger.Old){
            Ids.add(act.Id);
        }
        Set<Id> accIds = new Set<Id>();
        for(Opportunity opp : [Select Id, name, StageName, accountId from Opportunity where accountId in : Ids]){
            if(opp.StageName == 'Closed Won'){
               accIds.add(opp.accountId); 
            }
        }
        for(Account acc : Trigger.Old){
            if(accIds.contains(acc.Id)){
                acc.addError('Account cannot be deleted becuase it has Closed Won Opportunities..!');
            }
        }
    }
        if(Trigger.isBefore && Trigger.isInsert){
        for(Account acc : Trigger.new){
            acc.ShippingCity = acc.BillingCity;
        }
    }
    if(Trigger.isBefore && Trigger.isUpdate){
        List<Account> accList = new List<Account>();
        Set<Id> ids = new Set<Id>();
        for(Account acc : Trigger.New){
            system.debug('acc.BillingCity    '+acc.BillingCity);
            system.debug('OldBillingCity    '+Trigger.oldMap.get(acc.Id).BillingCity);
            if(acc.BillingCity != null && acc.BillingCity != Trigger.oldMap.get(acc.Id).BillingCity){
                acc.ShippingCity = acc.BillingCity;
            }
        }
        
    }
    if(Trigger.isAfter && Trigger.isUpdate){
        Set<Id> ids = new Set<Id>(); 
        for(Account acc : Trigger.New){
           
                ids.add(acc.Id);
            
        }
        if(ids.size()>0){
            List<Contact> conlist = new List<Contact>();
        for(Contact con : [Select id, email, account.email__c from Contact where accountId in : ids]){
            con.email = con.account.Email__c;
            conlist.add(con);
        }
            if(!conlist.isEmpty()){
                update conlist;
            }
      }
    }
/*      if(Trigger.isBefore && Trigger.isUpdate){
        for(Account acc : Trigger.new){
            acc.name = acc.name+' - '+userInfo.getFirstName();
        }
    }*/
    

}