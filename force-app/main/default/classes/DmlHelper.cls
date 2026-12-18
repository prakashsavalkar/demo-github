public class DmlHelper 
{

    public static void CreateBulkHRrecords()
    {
        List<Hiring_Manager__c> listHRrecords = new List<Hiring_Manager__c>();
        for(integer counter = 1; counter <=25; counter++)
        	{
                Hiring_Manager__c hr = new Hiring_Manager__c();
                hr.Name = 'Pletra HR - '+ counter;
                hr.Contact_Number__c = '9689553585';
                if(counter != 22)
                {	
                hr.Email__c = 'crm'+ counter + '@ontario.com';
            	}
            hr.Location__c = 'Kharadi';
            listHRrecords.add(hr);
        }        
        if(!listHRrecords.isEmpty()){
             //insert listHRrecords; DML statement generates exception at record 22 as the email field is req. So one operation failure all the transactions gets failed ie roll back. To avoid this below is database class method.
    		Database.SaveResult[] srList = Database.insert(listHRrecords,false); //Allow the partial processing
            for(Database.SaveResult res : srList)
                {
                	if(res.isSuccess()){
                    system.debug('Records inserted Successfully..');
                    system.debug('Record Id is..: '+res.Getid());
                }
                else
                	{
                        List<Hiring_Manager__c> errorRecord = new List<Hiring_Manager__c>();
                        for(Database.Error error : res.getErrors())
                        {
                            system.debug('Error Message is..: '+error.getMessage());
                            system.debug('Error Status Code is..: '+error.getStatusCode());
                            system.debug('Filed at which error occured..: '+error.getfields());
                        }
                	}
            }
       } 
          
	}
    public static void deleteBulkrecords(){
        List<Hiring_Manager__c> removeHRrecords = [select id, Name from Hiring_Manager__c where name like '%CRM%'];
            if(!removeHRrecords.isEmpty()){
            Database.DeleteResult[] result = Database.delete(removeHRrecords,false);
            for(Database.DeleteResult res : result){
                if(res.isSuccess()){
                    system.debug('Get ID of records deleted---: '+res.getErrors());
                    system.debug('HR records deleted Successfully........................!');
                }
                else{
                    for(Database.Error error : res.getErrors()){
                        system.debug('Records cannot be deleted due to error'+error.getMessage());
                        system.debug('Field at which error occured'+error.getfields());
                        system.debug('Status code of the Error'+error.getstatuscode());
                        
                    }
                }
            }
        }
    }
}