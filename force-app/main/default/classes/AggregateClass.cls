public class AggregateClass {
    
    public static void randomScenarioList(){
        Map<Integer, List<Integer>> inputMap = new Map<Integer, List<Integer>>();
        List<Integer> intValues = new List<Integer>{10, 20, 30, 40, 50};
        List<Integer> intValues1 = new List<Integer>{100, 200, 300, 400, 500};    
            inputMap.put(100, intValues);
        inputMap.put(1000, intValues1);
        system.debug('inputMap ==> '+inputMap);
        Map<Integer, Integer> outputMap = new Map<Integer, Integer>();
        for(Integer key : inputMap.keySet()){
            List<Integer> getIntList = inputMap.get(key);
            integer sum = 0;
            for(integer no : getIntList){
                sum += no;
            }
            if(!outputMap.containsKey(key)){
                outputMap.put(key, sum);
            }
        }
        system.debug('outputMap ==> '+outputMap);
    }
    
    
    public static void aggregatePractice(){
        AggregateResult[] aggResult = [Select  SUM(Amount)Amt, MAX(Amount)Maximum, MIN(Amount)Minimum, COUNT(Amount)Counts, Account.Name 
                                     FROM Opportunity 
                                     WHERE AccountId = '0012w00001qogy9AAA'
                                     GROUP BY Account.Name, AccountId];
        System.Debug('AggregateResult ::::::> : '+aggResult);
        System.Debug('AggregateResult aggResult.get(0) ::::::> : '+aggResult.get(0));
        for(AggregateResult aggRes : aggResult){
    		System.Debug('AggregateResult COUNT ::::::> : '+aggRes.get('Amt'));
        	System.Debug('AggregateResult SUM ::::::> : '+aggRes.get('Maximum'));
        	System.Debug('AggregateResult MAX ::::::> : '+aggRes.get('Minimum'));
        	System.Debug('AggregateResult MIN ::::::> : '+aggRes.get('Counts'));        
        }
    }
    
    public static void aggregatePracticeDupe(){
        AggregateResult[] aggResult = [Select  SUM(Amount), MAX(Amount), MIN(Amount), COUNT(Amount), Account.Name 
                                     FROM Opportunity
                                     WHERE AccountId = '0012w00001qogy9AAA'
                                     GROUP BY Account.Name, AccountId];
        System.Debug('AggregateResult ::::::> : '+aggResult);
        System.Debug('AggregateResult aggResult.get(0) ::::::> : '+aggResult.get(0));
     /*   for(AggregateResult aggRes : aggResult){
    		System.Debug('AggregateResult COUNT ::::::> : '+aggRes.get('0'));
        	System.Debug('AggregateResult SUM ::::::> : '+aggRes.get('1'));
        	System.Debug('AggregateResult MAX ::::::> : '+aggRes.get('2'));
        	System.Debug('AggregateResult MIN ::::::> : '+aggRes.get('3'));        
        }*/
    }
}