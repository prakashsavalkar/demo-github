public class OpportunitySFTriggerHandler {
       
     public static void doBeforeInsert(List<Opportunity> newOppList)
    {
        squareRootOppAmmount(newOppList);
      //  preventOpportunityCreation(newOppList);
        checkOppDuplicate(newOppList);
        
    }
    public static void doBeforeUpdate(List<Opportunity> newOppList)
    {
        squareRootOppAmmount(newOppList);
        // averageAmount(newOppList);
        
    }
    public static void doAfterUpdate(List<Opportunity> newAccList)
    {
        updateAccountRating(newAccList);
        TotalOfChildOpportunitiesAmount(newAccList);
        
    }
    public static void doAfterInsert(List<Opportunity> newAccList)
    {
        countOfChildOpportunities(newAccList);
        TotalOfChildOpportunitiesAmount(newAccList);
       
    }
      public static void doAfterDelete(List<Opportunity> oldAccList)
    {
        countOfChildOpportunities(oldAccList);
        TotalOfChildOpportunitiesAmount(oldAccList);
    }
    public static void countOfChildOpportunities(List<Opportunity> newAccList)
    {
        Set<Id> accountId = new Set<Id>();
        for(Opportunity opp :newAccList){
            accountId.add(opp.AccountId);
        }
        List<Account> updateAct = new List<Account>();
       	for(Account acc :[select id, Related_Opportunities__c, (select id from Opportunities) from account where id in : accountId])
        {
            acc.Related_Opportunities__c = acc.Opportunities.size();
            updateAct.add(acc);
        }
        if(!updateAct.isEmpty()){
            update updateAct;
        }
	}   
    public static void updateAccountRating(List<Opportunity> newAccList)
	{
        Set<Id> accId = new Set<Id>();
        for(Opportunity op : newAccList){
            if(op.StageName == 'Closed Won'){
            accId.add(op.AccountId);
                }
        }
        /* List<Account> updateAct = new List<Account>();
        for(Account acc : [Select id, rating from account where id in :accId]){
            Account a = new Account();
            a.id = acc.id;
            a.Rating = 'Hot';
            updateAct.add(a);
        } */
       List<Account> acc = [Select id, rating from account where id in :accId];
        List<Account> updateAct = new List<Account>();
        for(Account a : acc){
           Account act = new Account();
            act.id = a.id;
            act.rating = 'Hot';
            updateAct.add(act);
        } 
        if(!updateAct.isEmpty()){
            update updateAct;
                }
    }
    public static void TotalOfChildOpportunitiesAmount(List<Opportunity> newAccList)
    {
        Set<Id> accountId = new Set<Id>();
        for(Opportunity opp :newAccList){
            accountId.add(opp.AccountId);
        }
        List<Account> updateAct = new List<Account>();
       	for(Account acc :[select id, Total_Opportunity_Amount__c, (select id, amount from Opportunities) from account where id in : accountId])
        {
            decimal Total = 0;
            for(Opportunity opList : acc.Opportunities)
            	{
               	if(opList.amount!=null)
               	Total = Total + opList.amount;   
               	}
            	acc.Total_Opportunity_Amount__c = Total;
               	updateAct.add(acc);
        }	
        if(!updateAct.isEmpty()){
            update updateAct;
        }
        List<opportunity> optoupdate = new List<opportunity>();
    /*    for(Account acc :[select id, Related_Opportunities__c, Total_Opportunity_Amount__c, (select id, amount, avg_amount__c from Opportunities) from account where id in : accountId])
        {
           or(Opportunity opup : acc.opportunities){
                opup.Avg_Amount__c = acc.Total_Opportunity_Amount__c / acc.Related_Opportunities__c;
                optoupdate.add(opup);
            } 
            
         Map<Id, Account> accmap = new Map<Id, Account>([select id, Related_Opportunities__c, Total_Opportunity_Amount__c, (select id, amount, avg_amount__c from Opportunities) from account where id in : accountId]);
            system.debug('accmap========'+accmap);
            for(Opportunity opup : newAccList){
                Opportunity oppp = new Opportunity();
                oppp.id = opup.Id;
                oppp.Avg_Amount__c = accmap.get(opup.AccountId).Total_Opportunity_Amount__c / accmap.get(opup.AccountId).Related_Opportunities__c;
                system.debug('Avg_Amount__c========'+oppp.Avg_Amount__c);
                system.debug('Total Opp Amt ========'+accmap.get(opup.AccountId).Total_Opportunity_Amount__c);
                system.debug('Count of opp========'+accmap.get(opup.AccountId).Related_Opportunities__c);
                optoupdate.add(oppp);
                system.debug('optoupdate==='+optoupdate);
                
            } 
            
        } */
        for(Opportunity opoc : [select id, avg_amount__c, Account.id, Account.Total_Opportunity_Amount__c, Account.Related_Opportunities__c from Opportunity where Account.id in : accountId]){
                opoc.Avg_Amount__c = opoc.Account.Total_Opportunity_Amount__c / opoc.Account.Related_Opportunities__c;
                optoupdate.add(opoc);
            }
        if(!optoupdate.isEmpty()){
            if(!preventRecursion.firstCall){
                preventRecursion.firstCall = True;
            update optoupdate;
                }
        }
	}   
    public static void squareRootOppAmmount(List<Opportunity> newOppList)
    {
        Double result = 0;
        for(Opportunity op : newOppList)
        {
            if(op.Amount != null)
            result = math.sqrt(op.Amount);
            op.Sqrt_Amount__c = result;
        }
    }
    public static void preventOpportunityCreation(List<Opportunity> newOppList)
    {
        Set<Id> accids = new Set<Id>();
        for(Opportunity op : newOppList)
        {
                accids.add(op.AccountId);
        }
        Map<Id, Opportunity> mapOp = new Map<Id, Opportunity>();
        for(Opportunity opps : [SELECT id, stagename, AccountId from opportunity WHERE AccountId IN : accids])
        {
            if(opps.StageName != 'Closed Won' || opps.StageName != 'Closed Lost')
            {
           mapOp.put(opps.id, opps); 
            }
        }
         for(Opportunity op : newOppList)
        {
            if(mapOp.keyset().size()>1)      // Can use only size() method or keyset() or values() 
            {
                op.addError('You have more than 2 opportunities open, hence you cannot create new opportunites');
                }
        }   
        }
    public static void checkOppDuplicate(List<Opportunity> newOppList){
        Set<Id> accountids = new Set<Id>();    							// contains account Id whose Opportunity name has been entered. 
        for(Opportunity op : newOppList){
            if(op.name != null){
                accountids.add(op.AccountId);
            }
        }
        Map<ID, List<String>> AccountMap = new Map<ID, List<String>>();   // Contains Account id and all its related Opportunites Name
        for(Account acc : [SELECT Id, Name, (Select Name from Opportunities) from Account where ID in : accountids]){
            List<String> opName = new List<String>();                     // Contains all the Opportunities name whose Account Id was in Set. 
            for(Opportunity opp : acc.Opportunities){
                opName.add(opp.Name);
            }
            AccountMap.put(acc.Id, opName);
        }
        for(Opportunity oppNew : newOppList){
            if(AccountMap.get(oppNew.AccountId).contains(oppNew.Name)){
                oppNew.Name = 'Duplicate Record - '+oppNew.Name;
            }
        }
    }
}