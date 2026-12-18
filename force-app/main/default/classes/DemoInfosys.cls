public class DemoInfosys {
    public static void demomethod(){
        Map<Id, Opportunity> accOppMap = new Map<Id, Opportunity>();
        List<Account> accList = [Select Id, name from Account where Id in (Select AccountId from Opportunity) Limit 3];
        for(Opportunity opp : [Select Id, name, AccountId from Opportunity where AccountId in : accList]){
            accOppMap.put(opp.AccountId, opp);
        }
        
        System.debug('accOppMap :::::> '+accOppMap);
        System.debug('accOppMap.Keyset() :::::> '+accOppMap.keySet());
        System.debug('accOppMap.Values :::::> '+accOppMap.values());
        
        for(Opportunity opp : accOppMap.values()){
            system.debug('opp values'+opp );
        }
    }
    
    public static void updatelivedemomethod(Set<Id> oppids){
        System.debug('oppids ::::::::::::> '+oppids);
        Set<Id> accIds = new Set<Id>();
        List<Account> accountToUpdate = new List<Account>();
        for(Opportunity opp : [Select Id, AccountId from Opportunity where Id in : oppids]){
            accIds.add(opp.AccountId);
        }
        System.debug('accIds ::::::::::::> '+accIds);
        for(Account acc : [Select Id, name, Total_Amount__c, (Select Id, name, Aggregation_Flag__c, Amount from Opportunities) from Account Where Id in : accIds]){
            System.debug('Inside ::::::::::::> 2nd for');
            Decimal totalAmount = 0;
            Boolean shouldAggregate = true;
            for(Opportunity opp : acc.Opportunities){
                if(acc.Opportunities.size() == 1){
                    System.debug('Executing singleton');
                    acc.Total_Amount__c = opp.Amount;                 
                }
                else{
                    System.debug('Executing Multiple flag check');
                    if(!opp.Aggregation_Flag__c){
                        shouldAggregate = false;
                        break;
                    }
                    else{
                        totalAmount = totalAmount + opp.Amount;    
                    }
                }
            }
            if(shouldAggregate){
                acc.Total_Amount__c = totalAmount;
            }
            else{
                acc.Total_Amount__c = 0;
                
            }
            accountToUpdate.add(acc);
            system.debug('accountToUpdate List ::::::::> '+accountToUpdate);
            
        }
		if(!accountToUpdate.isEmpty()){
                update accountToUpdate;
            }        
    }
    
    public static void insertAccountThenContact(){
        List<Account> accList = new List<Account>();
        List<Contact> conList = new List<Contact>();	
        for(integer i = 0; i<5 ; i++){
            Account acc = new Account();
            acc.Name = 'Account '+i;
            accList.add(acc);
        }
        insert accList;
        for(Account act : accList){
            Contact con = new Contact();
            con.lastName = act.Name;
            con.AccountId = act.Id;
            conList.add(con);
        }
        insert conList;
    }
    
/*
When a contact get created then account should also  create and associate with account
	1.In account there is a field calles stattus__c(draft,Active ) on the time of account creation status can only set as 
	draft ,but i want on completion of this transaction status ,Active
*/
    public static void insertContactThenAccount(){
        Map<Id, Account> conAccMap = new Map<Id, Account>();
    	List<Contact> conList = new List<Contact>();
        List<Account> accList = new List<Account>();
        Contact con = new Contact();
		con.LastName = 'Demo Contact 234';
        conList.add(con);
        insert conList;
        System.debug('1 Contact Inserted ------> '+conList);
        for(Contact cont : conList){
            Account acc = new Account();
            acc.Name = cont.LastName;
            acc.Description = 'Draft';
            accList.add(acc);
            if(!conAccMap.containskey(cont.Id)){
                conAccMap.put(cont.Id, acc);
            }
        }
        system.debug('conAccMap before inserting Account >>>'+conAccMap);
        insert accList;
        System.debug('2 Account Inserted ------> '+accList);
        system.debug('conAccMap After inserting Account >>>'+conAccMap);
        List<Contact> updateCon = new List<Contact>();
        Set<Id> accIds = new Set<Id>();
        for(Contact con1 : conList){
            if(conAccMap.containsKey(con1.Id)){
                con1.AccountId = conAccMap.get(con1.Id).Id;
                updateCon.add(con1);
                accIds.add(conAccMap.get(con1.Id).Id);
            }
        }
        update updateCon;
        System.debug('3 Contact Updated ------> '+updateCon);
        updateAccount(accIds);
    }
    @future
    public static void updateAccount(Set<Id> accIds){
        System.debug('Future Called....');
        List<Account> accListUpdate = new List<Account>();
        for(Account acc : [Select Id, Description from Account where Id in : accIds]){
            acc.Description = 'Active';
            accListUpdate.add(acc);
        }
        if(!accListUpdate.isEmpty()){
            System.debug('4 Account Updated ------> '+accListUpdate);
        	update accListUpdate;    
        }
        
    }
    
    public static void oppCustomRollupLogic(){
        Map<Id, Decimal> oppAmountAgg = new Map<Id, Decimal>();
        for(Opportunity opp : [Select Id, Amount, AccountId from Opportunity where AccountId = '0012w00001qogy9AAA']){
            if(oppAmountAgg.containsKey(opp.AccountId)){
                oppAmountAgg.put(opp.AccountId, oppAmountAgg.get(opp.AccountId) + opp.Amount);
            }
            else{
                oppAmountAgg.put(opp.AccountId, opp.Amount);
            }
        }
        system.debug('oppAmountAgg ------> '+oppAmountAgg);
    }
}