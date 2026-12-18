public class JSON_Example_2 {
	public integer age;
    public account acc;
    public Employee__c emp;
    public JSON_Example_2(){
        String str = '{"Name":"Pletra", "Industry":"Banking","Phone":"020-7030285"}';
        age = (Integer)JSON.deserialize('10', Integer.class);
        acc = (Account)JSON.deserialize(str, Account.class);
        String emp1 = '{"Name":"Prakash Savalkar","Skills__c":"Developer","Phone__c":"8983531705"}';
        emp = (Employee__c)JSON.deserialize(emp1, Employee__c.class);
    }
}