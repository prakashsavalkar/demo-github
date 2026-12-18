public class CaseTriggerHandler {
    public static void doBeforeInsert(List<Case> newCaseList) {
        //caseOrigin(newCaseList);
    }
    
    public static void doAfterUpdate(List<Case> newCaseList, Map<Id, Case> oldMap) {
        //casePromptActionOnClose(newCaseList, oldMap);
        update_Account_Rating(newCaseList, oldMap);
    }
    
    /*
	Update account rating according to number of Closed cases related to account
	*/
    public static void update_Account_Rating(List<Case> newCaseList, Map<Id, Case> oldMap){
        if(!newCaseList.isEmpty()){
        	Set<Id> accountIds = new Set<Id>();
            Map<Id, Integer> accMap = new Map<Id, Integer>();
            List<Account> accountList = new List<Account>();
            for(Case cse : newCaseList){
                if(cse.Status == 'New' && cse.AccountId != null && cse.Status != oldMap.get(cse.Id).Status){
                    accountIds.add(cse.AccountId);
                }
            }
            system.debug('accountIds 24 ::::::> '+accountIds);
            for(Case cs : [Select Id, AccountId, Status from Case where AccountId in : accountIds AND Status = 'New']){
                if(accMap.containsKey(cs.AccountId)){
                    accMap.put(cs.AccountId, accMap.get(cs.AccountId) + 1);
                }
                else{
                    accMap.put(cs.AccountId, 1);
                }
            }
            system.debug('accMap 32 ::::::> '+accMap);
            for(Id ids : accMap.keySet()){
                Account acc = new Account();
                acc.Id = ids;
                if(accMap.get(ids) <= 2){
                    acc.Rating = 'Cold';
                }
                else if(accMap.get(ids) > 2 && accMap.get(ids) <= 5){
                    acc.Rating = 'Warm';
                }
                else if(accMap.get(ids) > 5){
                    acc.Rating = 'Hot';
                }
                accountList.add(acc);
                system.debug('accountList 45 ::::::> '+accountList);
            }
            if(!accountList.isEmpty()){
                update accountList;
                system.debug('accountList 49 ::::::> '+accountList);
            }
        }
        
        
    }
    
    /*
	Whenever a Case record is closed with a 'High Priority' status, an email should be sent to the assigned agent to thank them for their prompt action. 
	Develop an Apex trigger to handle this requirement.
	*/
    public static void casePromptActionOnClose(List<Case> newCaseList, Map<Id, Case> oldMap){
        List<Messaging.SingleEmailMessage> emailList = new List<Messaging.SingleEmailMessage>();
        Set<Id> ownId = new Set<Id>();
        for(Case cs : newCaseList){
            if(cs.Status == 'Closed' && cs.Status != oldMap.get(cs.Id).Status && cs.Priority == 'High'){
             	ownId.add(cs.OwnerId);   
            } 
        }
        List<String> emailAddress = new List<String>();
        for(User ur : [select email from user where Id in : ownId]){
        system.debug('emailAddress ==> '+emailAddress);
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        String[] sendingTo = new String[]{ur.email};
        system.debug('sendingTo ====> '+sendingTo);    
        email.setToAddresses(sendingTo);
        email.setSubject('Thanks for the prompt action..!');
        email.setPlainTextBody('Body Text Thanks for the prompt action..!');
        emailList.add(email);
        }
        
        Messaging.sendEmail(emailList);
    }
        public static void caseOrigin(List<Case> newCaseList) {
            for(Case ca : newCaseList){
                if(ca.Origin=='email'){
                    ca.Status='new';
                    ca.Priority='Medium';
                }
            }
        
        }

}