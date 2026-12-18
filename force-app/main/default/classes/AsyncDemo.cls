public class AsyncDemo {
    public static List<sObject> accDemo(){
        List<Account> acc = [select Id from Account];
        List<Contact> con = [select Id from Contact];
        List<Opportunity> opp = [select Id from Opportunity];
        if(!acc.isempty()){
        return acc;    
        }
        else if(!con.isempty()){
        return con;    
        }
        else if(!opp.isempty()){
        return opp;
        }
        else {
            return null;
        }
	}
    public static List<Account> accountDemo(){
        for(integer i=1; i<=102; i++){
            List<Account> accList = [select Id from Account];
            system.debug('Iteration '+i);
            return accList;
        }
        return null;
    }
    
    public static void accountDemo1(){
        for(integer i=1; i<101; i++){
            List<Account> accList = [select Id from Account];
            system.debug('Iteration '+i);
        }
        
    } 
}