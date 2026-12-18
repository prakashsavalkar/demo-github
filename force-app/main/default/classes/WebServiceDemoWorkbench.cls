/*
WebServiceDemoWorkbench class exposes 2 methods that each handle a different HTTP request: GET and POST. 
You can call these annotated methods from a client by issuing HTTP requests.
*/

@RestResource(urlMapping = '/prakashDemo/*')  //@RestResource enables you to expose an Apex class as a REST resource. To use this annotation, your Apex class must be defined as global.
Global class WebServiceDemoWorkbench {
    @HttpGet
    global static Account doGETRequest(){
        
        RestRequest req = RestContext.request;
        system.debug('req ::::::::> '+req);
        RestResponse res = RestContext.response;
        
        String accId = req.requestURI.subString(req.requestURI.lastIndexOf('/')+1);
        
        Account accRecords = [Select Id, name, Rating, Phone from Account where Id =: accId];
        return accRecords;
        
    }
    
    @HttpPost
    Global static String doPOSTRequest(String wName, String wPhone, String wDescription){
		Account acc = new Account();
        acc.name = wName;
        acc.Phone = wPhone;
        acc.Description = wDescription;
        insert acc;
        return 'Account Created Successfully...! '+' Created Records Id is : '+acc.Id;
    }
}