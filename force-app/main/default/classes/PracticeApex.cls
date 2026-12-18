public class PracticeApex {
    public static List<Account> createAccount(){
        List<Account> accList = new List<Account>();
        Account acc = new Account();
        acc.name = 'Demo Account Testing thru class';
        accList.add(acc);   
        insert accList;    
        return accList;
    }
    
    public static List<Account> createAccount(integer count){
        List<Account> accList = new List<Account>();
        for(integer i=1; i<=count; i++){
        Account acc = new Account();
        acc.name = 'PracticeApex '+i;
        accList.add(acc);   
            }
        insert accList;    
        return accList;
    }
}