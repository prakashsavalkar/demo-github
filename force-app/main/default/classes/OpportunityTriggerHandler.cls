public class OpportunityTriggerHandler {
    public static void doBeforeInsert(List<Opportunity> newOppList){
        //oppCheckBox(newOppList);
    }
        public static void doBeforeUpdate(List<Opportunity> newOppList){
       // oppCheckBox(newOppList);
    }
        public static void doAfterUpdate(List<Opportunity> newOppList){
      //  oppCheckBox(newOppList);
    }
    public static void doAfterInsert(List<Opportunity> newOppList){
        NumberOfOpportunities(newOppList);
        AdvanceRollup(newOppList);
        updateAccountStageStatus(newOppList);
        createTaskOnOppCreation(newOppList);
    }
    
    public static void doAfterDelete(List<Opportunity> newOppList){
        updateAccountStageStatus(newOppList);
    }
	
    /*
	Imagine you're working on a Salesforce project for a company that wants to automate a process related to their opportunities. 
	They want to ensure that when a new opportunity is created with an amount greater than $100,000, a task is automatically assigned to the account manager associated 
	with the opportunity's account. Develop an Apex trigger to accomplish this task.
	*/
    public static void createTaskOnOppCreation(List<Opportunity> newOppList){
        List<Task> taskList = new List<Task>();
        Set<Id> accIds = new Set<Id>();
        for(Opportunity opp : newOppList){
            if(opp.AccountId != null){
                accIds.add(opp.AccountId);
            }
        }
        map<Id, task> tskMap = new map<Id, task>();
        for(task tk : [Select whatid from task where AccountId in:  accIds]){
            if(!tskMap.containskey(tk.whatId)){
                tskMap.put(tk.whatId, tk);
            }
        }
        system.debug('tskMap :::::' + tskMap );
        for(Opportunity opp : newOppList){
            if(opp.AccountId != null && opp.Amount > 100000 && !tskMap.containsKey(opp.AccountId)){
                Task tsk = new Task();
                tsk.WhatId = opp.AccountId;
                tsk.Subject = 'Please work on this High Head Opportunity';
                tsk.Priority = 'High';
                tsk.Status = 'Not Started';
                taskList.add(tsk);
            }
        }
        insert taskList;
    }
    
    public static void updateAccountStageStatus(List<Opportunity> newOppList){
        Set<id> accIds = new Set<id>();
        map<string , integer> countMap = new Map<string, integer>();
        integer count = 0;
        if(!newOppList.isEmpty()){
            for(opportunity o : newOppList){
                if(o.accountId != null){
                    accIds.add(o.accountId);
                }
            }
        }
        
        if(!accIds.isEmpty()){
            List<opportunity> oppList = [SELECT id ,RecordStatus__c,accountId from opportunity WHERE accountId IN: accIds AND RecordStatus__c != Null];
            for(Opportunity o: oppList){
                if(o.RecordStatus__c == 'won'){
                    count ++;
                    if(!countMap.containsKey(o.accountId)){
                        countMap.put(o.accountId , 1);
                    }else{
                        countMap.put(o.accountId , countMap.get(o.accountId)  + 1);
                    }
                }else{
                    count ++;
                    if(oppList.size()  == count){
                        countMap.put(o.accountId , count );
                    }
                }
                
            }
        }
        if(!countMap.isEMpty()){
            for(account a : [SELECT id from Account WHERE id IN: countMap.keySet()]){
                
            }
        }
                
        
        
        
        
        
        
        
        
        
        
      /*  Set<Id> accIds = new Set<Id>();
        List<Account> accList = new List<Account>();
        Map<Id, String> accmap = new Map<Id, String>();
        for(Opportunity opp : newOppList){
            if(opp.RecordStatus__c != null && opp.AccountId != null){
                accIds.add(opp.AccountId);
            }
        }
        Map<Id, Integer> wonCountMap = new Map<Id, Integer>();
        Map<Id, Integer> lostCountMap = new Map<Id, Integer>();
        for(Opportunity opps : [select AccountId, Id, RecordStatus__c from Opportunity where AccountId in : accIds]){

            if(opps.RecordStatus__c == 'Won'){
                if(wonCountMap.containsKey(opps.AccountId)){
                    wonCountMap.put(opps.AccountId, wonCountMap.get(opps.AccountId) +1);
                }
                else{
                    wonCountMap.put(opps.AccountId, 1);
                        
                }
            }
            else{
                if(lostCountMap.containsKey(opps.AccountId)){
                    lostCountMap.put(opps.AccountId, lostCountMap.get(opps.AccountId) +1);
                }
                else{
                    lostCountMap.put(opps.AccountId, 1);
                }
            }
 		}
        for(Id actId : accIds){
            if(wonCountMap.get(actId) > lostCountMap.get(actId) || lostCountMap.get(actId) == null){ 
               system.debug('lostCountMap id value :::::> '+lostCountMap.get(actId));
                accmap.put(actId,'Won');
                
            }
            else if(wonCountMap.get(actId) < lostCountMap.get(actId) || wonCountMap.get(actId) == null){ 
               accmap.put(actId,'Lost');
            }
        }
        system.debug('accmap ===> '+accmap);
        for(Id ids : accmap.keySet()){
            Account acc = new Account();
            acc.Id = ids;
            acc.RecordStatus__c = accmap.get(ids);
            accList.add(acc);
        }
        system.debug('DML on Account ==> '+accList); 
        if(!accList.isEmpty()){
            update accList;
        }*/
    }
    
    public static void oppCheckBox(List<Opportunity> newOppList){
        for(Opportunity op:newOppList){
            if(op.StageName =='Closed Won' && op.IsValueCorrect__c == false){
                op.IsValueCorrect__c=true;
            }
            else{
                op.IsValueCorrect__c=false;
            }
        }
    }
    public static void NumberOfOpportunities(List<Opportunity> newOppList){
        Set<Id> accIdSet = new Set<Id>();
        List<Account> accToUpdate = new List<Account>();
        for(Opportunity op:newOppList){
        accIdSet.add(op.AccountId);    
        }
                for(Account ac:[select id, name, Total_Opportunities__c, (select id from Opportunities) from account where Id in:accIdSet]){
            	ac.Total_Opportunities__c = ac.Opportunities.size();
                accToUpdate.add(ac);
        }
        if(!accToUpdate.isEmpty()){
            update accToUpdate;
        }
    }
    
    public static void AdvanceRollup(List<Opportunity> newOppList){
        System.debug('######################### This AdvanceRollup Trigger got executed ####################');    
        List<Account> accList = new List<Account>();
        Map<Id, Decimal> oppMap = new Map<Id, Decimal>();
        for(Opportunity opp : newOppList){
            if(opp.AccountId != null){
            	oppMap.put(opp.AccountId, opp.Amount);   
            }
        }
        for(Account acc : [select Id, Total_Opportunity_Amount__c from Account where Id in : oppMap.keySet()]){
            if(acc.Total_Opportunity_Amount__c == null){
                acc.Total_Opportunity_Amount__c = oppMap.get(acc.Id);
                accList.add(acc);	
            }
            else{
                acc.Total_Opportunity_Amount__c = acc.Total_Opportunity_Amount__c + oppMap.get(acc.Id);	
                accList.add(acc);
            }
        }
        if(!accList.isEmpty()){
            update accList;
        }
    }
}