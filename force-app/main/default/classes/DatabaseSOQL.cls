public class DatabaseSOQL {
    
/*Static SOQL Single Record retrived and displayed Call : DatabaseSOQL.singleRecord();*/
    public static void singleRecord(){    
    Account acc =[select id, name, rating, annualrevenue from account where name = 'shambhu rudransh'];
    System.debug('Account name is---->'+acc.name);
    System.debug('Account Rating is---->'+acc.rating);
    System.debug('Account AnnualRevenue is---->'+acc.annualrevenue);
	}
/*Static SOQL Multiple Record retrived and displayed. Call : DatabaseSOQL.multipleRecord();*/
    public static void multipleRecord(){
    List<Account> listAccount =[select id, name, rating, annualrevenue from account];
	if(!listAccount.isEmpty()){
        for(Account acc : listAccount){
            system.debug('Account Name is ----->'+acc.name);
            system.debug('Account Rating is ----->'+acc.rating);
            system.debug('Account Annual Revenue is ----->'+acc.annualrevenue);
            system.debug('-----------------------------------------------------');
            }
          }
    }
/*Dynamic SOQL Multiple Record retrived and displayed. Call : DatabaseSOQL.dynamicSOQL();*/    
    public static void dynamicSOQL(){
        string fetch = 'select id, name, rating, annualrevenue from account';
		List<Account> listAccount = Database.Query(fetch);
        	system.debug('Number of Records----> '+listAccount.size());
		if(!listAccount.isEmpty()){
    		for(Account acc : listAccount){
            system.debug('Account Name is :'+acc.name);
            system.debug('Account Rating is :'+acc.rating);
            system.debug('Account Annual Revenue is :'+acc.annualrevenue);
            system.debug('-----------------------------------------------------');
    			}
			}

    	}
/*Dynamic SOQL in the For Loop. Call : DatabaseSOQL.soqlInFor();*/    
    public static void soqlInFor(){
        string fetch = 'select id, name, rating, annualrevenue from account';
			for(Account acc : Database.Query(fetch)){
            system.debug('Account Name is :'+acc.name);
            system.debug('Account Rating is :'+acc.rating);
            system.debug('Account Annual Revenue is :'+acc.annualrevenue);
            system.debug('-----------------------------------------------------');
    			}
			}
/*Map Collection Constructor to store Query results in Map from a list. Call : DatabaseSOQL.GetAllAccountsMap();*/   
    public static void GetAllAccountsMap(){
        Map<Id, Account> accountMap = new Map<Id, Account>();
        system.debug('Initial Records in Map : '+accountMap.size());
        List<Account> listAccount =[select id, name, rating, annualrevenue from account];
        system.debug('Records in List : '+listAccount.size());
        if(!listAccount.isEmpty()){
            for(Account act : listAccount){
                accountMap.put(act.id, act);
            }
            system.debug('Final Records in Map : '+accountMap.size());
            system.debug('Records in Map : '+accountMap);
        }
    }
/*Map Collection Constructor to store Query results in Map directly. Call : DatabaseSOQL.GetAllAccountsInMap();*/   
    public static void GetAllAccountsInMap(){
        Map<Id, Account> accountMap = new Map<Id, Account>([select id, name, rating, annualrevenue from account]);
        for(Account act : accountMap.values()){
            System.debug('Account Record details'+act);
        }    
        system.debug('Total Records in Map : '+accountMap.size());
            system.debug('Records in Map : '+accountMap);
        }
/*SOQL Limit Clause  */
    public static void GetAccountsByLimit(){
        List<Account> listAccount =[select id, name from account limit 2];
        if(!listAccount.isEmpty()){
            for(Account act : listAccount){
                System.debug('Account records :'+act);
            }
        }
    }
/*SOQL ALL ROWS Clause  */
    public static void GetAccountsByAllRows(){
        List<Account> listAccount =[select id, name from Account ALL ROWS];
		System.debug('Total Accounts :'+listAccount.size());
    }
/*SOQL Order By Clause  */
    public static void GetAccountsOrderBy(){
        for(Account acc :[select id, name, AnnualRevenue from Account Order by annualrevenue DESC Limit 5]){
        System.debug(acc);    
        }
	}    
/*SOQL OFFSET Clause  */
    public static void GetAccountsOffset(){
        for(Account acc :[select id, name, AnnualRevenue from Account Order by name LIMIT 20 OFFSET 5]){
        System.debug(acc);    
        }
	}    
/*SOQL FOR UPDATE Clause  */
    public static void GetAccountsForUpdate(){
        for(Account acc :[select id, name, rating, Industry, AnnualRevenue from Account FOR UPDATE]){
        System.debug(acc);    
        }
	}    
/*SOQL FOR Where Clause  */
    public static void GetAccountsWhere(){
        for(Account acc :[select id, name, rating, Industry, AnnualRevenue from Account WHERE industry = 'IT' and annualrevenue > 1000]){
        System.debug(acc);    
        }
	}    
public static void whereClause(){
        for(Account acc :[select id, name, rating, Industry, AnnualRevenue from Account WHERE industry = 'IT' and annualrevenue > 1000 and active__c = 'Yes']){
        System.debug(acc);    
        }
	}
/*SOQL for Record Count "COUNT()"  */
    /*Static SOQL*/
    public static void GetRecordsCount(){
        integer recordCount = [select count() from account];
        System.debug('Total records in Accounts are : '+recordCount);    
        
    /*Dynamic SOQL*/
    string fetch = 'select count() from account';
    integer totalCount = Database.countQuery(fetch);
    system.debug('Total Count is : '+totalCount);
    }
    
/*SOQL for IN Operator */
    public static void useOfINoperator(){
        List<Account> accList = [select id , name, industry from account where industry IN ('IT')];
        if(!accList.isEmpty()){
            for(Account acc : accList){
                system.debug(acc);
            }
        }
    }
        public static void useOfIn(){
            List<String> industryName = new List<String>{'Telecom','Construction','IT','Consulting'};
                for(Account acc : [select id, name, industry from account where industry IN : industryName]){
                system.debug(acc);
            }
    }
}