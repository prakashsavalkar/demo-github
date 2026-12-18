public class demo123 {
    public static List<Contact> getAcc(){
        List<Contact> conList = new List<Contact>();
        for(Account acc : [Select Id, name from Account Limit 5]){
            Contact con = new Contact();
            con.LastName = acc.Name;
            con.AccountId = acc.Id;
            conList.add(con);
        }
        if(!conList.isEmpty()){
            try{
                insert conList;
            }
            catch(Exception e){
                System.debug('Dml Exe  '+e);
            }
        }
        return conList;
    }
    
    //public static void doAfterInsert(List<Account> newAccList){
    //    addPrefix(newAccList);
    //}
    
    public static void addPrefix(List<Account> newAccList){
        if(newAccList != null){
            for(Account acc : newAccList){
                acc.Name = 'Executive '+ acc.Name;
            }    
        }
        
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
}

/* query 5 acc create 5 contacts associate these with 5 accounts */