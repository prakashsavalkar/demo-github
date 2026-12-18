public class MapDemo {
    public static void modify(){
    	Map<Id, List<Opportunity>> accMap = new Map<Id, List<Opportunity>>();
        List<Account> accList = [Select id, name, industry, rating, phone, (select id, name, amount, closedate, stagename from opportunities) from account];
        for(Account acc : accList){
            system.debug('***********************************');
            accMap.put(acc.Id, acc.opportunities);
            system.debug(+accMap.keyset());
            system.debug('***********************************');
        }
    }
}