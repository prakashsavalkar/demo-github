trigger TriggerPracticeAccount on Account (before insert, before delete, after insert) {
    if(Trigger.IsBefore && Trigger.IsInsert){
        for(Account acc : Trigger.New){
            if(acc.AnnualRevenue == null)
            {
            acc.addError('Please update Annual Revenue for Account '+ acc.Name);
            }
        }
    }
    
    if(Trigger.IsDelete && Trigger.IsBefore){
        Set<Id> accIds = new Set<Id>();
        for(Account acc : Trigger.Old){
                accIds.add(acc.Id);
        }
        Set<Id> oopIds = new Set<Id>();
        List<opportunity> opp = [SELECT AccountId, StageName FROM Opportunity WHERE AccountId IN:accIds];
        for(opportunity opp1 : opp){
            if(opp1.StageName == 'Closed Won')
            {
                oopIds.add(opp1.AccountId);
            }
        }
        for(Account acc1 : Trigger.Old){
            if(oopIds.contains(acc1.Id))
                acc1.addError('Account has related Opportunity whose stage is either Closed Won Or Closed Lost');
            
        }
    }
    
    if(Trigger.IsAfter && Trigger.IsInsert){
        List<Contact> conList = new List<Contact>();
        for(Account acc : Trigger.New){
            Contact con = new Contact();
            con.AccountId = acc.Id;
            con.LastName = acc.name;
            con.Email = acc.Email__c;
            conList.add(con);
        }
        if(!conList.isEmpty()){
            insert conList;
        }
    }
    
    if(Trigger.IsAfter && Trigger.IsInsert){
        List<Task> taskList = new List<Task>();
        for(Account acc : Trigger.New){
            Task t = new Task();
            t.Subject = 'Call';
            t.Priority = 'High';
            //t.Status = 'Not Started';
            t.WhatId = acc.Id;
            taskList.add(t);            
        }
        if(!taskList.isEmpty()){
            insert taskList;
        }
    }
    
    if(Trigger.IsBefore && Trigger.IsInsert){
        Set<String> actName = new Set<String>();
        for(Account acc : Trigger.New){
            actName.add(acc.name);
        }
        system.debug('actName =====> '+actName);
        
        Map<String, Account> nameFound = new Map<String, Account>();
        for(Account existName : [select name from Account where name in: actName]){
            nameFound.put(existName.name, existName);
        }
        system.debug('nameFound ====> '+nameFound);
        
        for(Account act : Trigger.New){
            if(nameFound.containskey(act.name)){
                act.addError('Account with name '+act.name+' already exists');
            }
        }
    }
    
    if(Trigger.IsInsert && Trigger.IsBefore){
        for(Account acc : Trigger.New){
            acc.Description = 'Account Created by '+system.UserInfo.getName();
        }
    }
    
    /*if(Trigger.IsInsert && Trigger.IsAfter){
        List<Messaging.SingleEmailMessage> message = new List<Messaging.SingleEmailMessage>();
        Contact con = [select id from contact where AccountId in: Trigger.New limit 1];
        for(Account acc : Trigger.New){
            List<String> emailId = new List<String>();
            emailId.add(acc.Email__c);
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
           // mail.setToAddresses(emailId);
            mail.setTemplateId([select id from EmailTemplate where DeveloperName='DemoTemplate'].id);
            mail.setTargetObjectId(con.Id);
            message.add(mail);
            
        }
        if(!message.isEmpty()){
            Messaging.sendEmail(message);
        }
    }*/
}