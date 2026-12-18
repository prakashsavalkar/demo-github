public class AvoidInsertFailure {
    public static void updateEmployeeError(){
        List<Employee__c> updateList = new List<Employee__c>();
        for(Employee__c emp : [SELECT  id, Employee_ID__c, Designation__c FROM Employee__c where name like '%Employee%'limit 15]){
            emp.Designation__c = 'Developer';
            if(emp.Employee_ID__c=='A-0015'){
                emp.Designation__c = '';    
            }
            updateList.add(emp);
        }
        
        Database.SaveResult[] result = Database.update(updateList, false);
        List<id> errorList = new List<id>();
        for(Database.SaveResult res : result){
            if(res.isSuccess()){
                System.Debug('Employee Record has been updated Successfully..!');
                System.debug('Updated Records Id : '+res.getId());
                
            }
            else{
                for(Database.Error err : res.getErrors()){
                    errorList.add(res.getId());
                    system.debug('The following Error has occured..!');
                    system.debug('Error Status code is-----> : '+err.getStatusCode()+' : Error Message is-----> :'+err.getMessage());
                    system.debug('Account filed that affected this error'+err.getFields());
                    System.debug('Error Record Id : '+res.getId());
                }
            }
        }
        system.debug('Error List Data---------> :'+errorList);
        system.debug('SaveResults-------------> :'+result);
    }
}