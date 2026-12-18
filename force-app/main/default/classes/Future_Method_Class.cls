public class Future_Method_Class {
    @future
    public static void createAccount(){
        Account acc = new Account();
        acc.name = 'Demo Account Mixed DML';
        insert acc;
    }
}