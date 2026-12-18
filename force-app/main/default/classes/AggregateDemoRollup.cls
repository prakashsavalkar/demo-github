public class AggregateDemoRollup {
    public static void aggregate_Functionality(){
        List<AggregateResult> aggResult = [SELECT AccountId, Account.Name, SUM(Amount) TotalSum, Count(Id) TotalCount 
                                           from Opportunity 
                                           where AccountId IN ('0012w00000LzeJzAAJ', '0012w00000LzeJuAAJ')
                                           group by AccountId, Account.Name];
        System.debug('AggregateResult :::::::::> '+aggResult);
    	List<Account> accList = new List<Account>();
        for(AggregateResult ar : aggResult){
		system.debug('TotalCount :::::: '+(Integer) ar.get('TotalCount'));
		system.debug('TotalSum :::::: '+(Decimal) ar.get('TotalSum'));   
        system.debug('Name :::::: '+ ar.get('Name'));
            Account acc = new Account();
            acc.Id = (Id) ar.get('AccountId');
            acc.Total_Opportunities__c = (Integer) ar.get('TotalCount');
            acc.Total_Opportunity_Amount__c = (Decimal) ar.get('TotalSum');
            accList.add(acc);
    	}
        update accList;
    }
}