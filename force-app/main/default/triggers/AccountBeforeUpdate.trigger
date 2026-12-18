trigger AccountBeforeUpdate on Account (before update, after update, before insert, after insert) {
    
  /*  if(Trigger.isBefore && Trigger.isUpdate){
        Set<Id> accIds = new Set<Id>();
        for(Account acc : Trigger.New){
            accIds.add(acc.id);
        }
        decimal total = 0;  
        Map<Id,Decimal> oppAmount = new Map<Id,Decimal>();
        Map<Id,string> oppIds = new Map<Id,string>();
        Map<Id,Opportunity> oppCount = new Map<Id,Opportunity>();
        for(Opportunity opp: [select Id, AccountId, Amount from Opportunity WHERE AccountId in: accIds])
        {
            if(oppAmount.containsKey(opp.AccountId) && oppIds.containskey(opp.AccountId))
            {
                total = oppAmount.get(opp.AccountId)+opp.Amount;
                oppamount.put(opp.AccountId,total);
                oppCount.put(opp.Id, opp);
                String ids = oppIds.get(opp.accountid)+', \n'+opp.id;
                oppIds.put(opp.AccountId,ids);
            }
            else {
                oppAmount.put(opp.accountid, opp.Amount);
                oppIds.put(opp.accountid,opp.id);
                oppCount.put(opp.Id, opp);
            }
            
        }
        system.debug('Opportunities Ids to be updated to account '+oppIds.keyset());
        system.debug('Opportunities Ids Map '+oppIds);
        for(Account acc :trigger.new)
        {
            acc.Total_Opportunity_Amount__c = oppAmount.get(acc.Id);
            acc.Description = oppIds.get(acc.Id);
            acc.Total_Opportunities__c = oppCount.size();
        }
    }*/
    
  /*  if(Trigger.IsUpdate && Trigger.IsBefore){
        Set<Id> accountIds = new Set<Id>();
        for(Account acc : Trigger.New){
            accountIds.add(acc.Id);
        }
        Decimal total;
        Map<Id, Decimal> contactAmount = new Map<Id, Decimal>();
        Map<Id, Contact> contactCount = new Map<Id, Contact>();
        for(Contact con : [Select Id, AccountId, Amount__c from Contact WHERE AccountId in: accountIds]){
            if(contactAmount.containsKey(con.AccountId))
            {
               total = contactAmount.get(con.AccountId) + con.Amount__c;
               contactAmount.put(con.AccountId, total);
               contactCount.put(con.Id, con);
            }
            else {
                contactAmount.put(con.AccountId, con.Amount__c);
                contactCount.put(con.Id, con);
            }
        }
        for(Account acc : Trigger.new){
            acc.Total_Contacts__c = contactCount.size();
            acc.Total_Amount__c = contactAmount.get(acc.Id);
        }
    }*/
   
//Account is created or updated if no associated contact then create a contact & update the account field checkbox.
    if(Trigger.isBefore && Trigger.isInsert)
    {
        AccountBeforeUpdateHandler.doBeforeInsert(Trigger.New);
    }
    
    if(Trigger.isAfter && Trigger.isInsert)
    {
        AccountBeforeUpdateHandler.doAfterInsert(Trigger.New);  
    }
    
    if(Trigger.isBefore && Trigger.isUpdate)
    {
        AccountBeforeUpdateHandler.doBeforeUpdate(Trigger.New);  
    }
    
    if(Trigger.isAfter && Trigger.isUpdate)
    {
        //AccountBeforeUpdateHandler.doAfterUpdate(Trigger.New);
        Set<Id> accToQuery = new Set<Id>(); 
        for(Account acc : Trigger.New){
            if(acc.Phone != Trigger.OldMap.get(acc.Id).Phone){
                accToQuery.add(acc.Id);
                system.debug('Inside the trigger');                 
            }
        }
        List<Contact> conList = new List<Contact>();
        //below SOQL will give only the second contact on which the phone is to be updated
        for(Contact con : [Select AccountId, Phone, Account.Phone from Contact where AccountId in : accToQuery order by CreatedDate desc Limit 1 offset 1]){
            con.Phone = con.Account.Phone;
            conList.add(con);           
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
    //Prevent Duplicate account insertion
    if(Trigger.IsInsert && Trigger.isBefore) {
    /*  Set<String> names = new Set<String>();
        Set<String> phone = new Set<String>();
        
        for(Account acc : Trigger.New){
            names.add(acc.Name);
            phone.add(acc.Phone);
            }
        List<Account> existingNames = [select Id, Name, phone from Account where name IN: names AND phone IN: phone];
        for(Account acc : Trigger.New){
            if(existingNames.size()>0){
                acc.addError('An account with the same Name and/or Phone already exists..!');
            }
            
        } */
    }
    
    if(Trigger.isUpdate && Trigger.IsAfter){
        Set<Id> accIds = new Set<Id>();
        for(Account acc : Trigger.New){
            if(acc.BillingCity != null && acc.BillingCity != Trigger.OldMap.get(acc.Id).BillingCity){
                accIds.add(acc.Id);
                System.debug('New City is ==> '+acc.BillingCity+' Old City is ==> '+Trigger.OldMap.get(acc.Id).BillingCity);
                 System.debug('accIds ====> '+accIds);
            }
            else{
                System.debug('City was Changed');
            }
        }
        
    }
    
    
    
    
    
    
    
    
    
}