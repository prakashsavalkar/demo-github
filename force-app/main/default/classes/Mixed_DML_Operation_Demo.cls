public class Mixed_DML_Operation_Demo {
    public static void Do_DML_Operation(){
        User deactivateUser = [Select Id, username, isActive, Dashboard_Pal__Default_Dashboard__c from user where username = 'abc.xyz@example.com' limit 1];
        if(deactivateUser.Id != null){
           deactivateUser.isActive = true;
           //deactivateUser.Dashboard_Pal__Default_Dashboard__c = 'Hello'; 
           update deactivateUser;
        }
       // Future_Method_Class.createAccount();
        //Account acc = new Account();
        //acc.name = 'Demo Account Mixed DML';
        //insert acc;
        PerformNonSetupDML();
    }
    
    @future
    public static void PerformNonSetupDML(){
        Account acc = new Account();
        acc.name = 'Demo Account Mixed DML';
        insert acc;
    }
    
}

// if the setup object is having some custom field and we are performing DML on Setup objects custom field as well as nonsetup object then MIXED DML wont occur
// But if we are performing the DML on Standard field of setup object on Non Setup object as well then MIXED DML will occur