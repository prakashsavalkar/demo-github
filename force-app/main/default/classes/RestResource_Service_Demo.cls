@RestResource(urlmapping = '/createAccount/*')   // url mapping is the pseudo name of our method/class
    Global class RestResource_Service_Demo {		// Our Endpoint url https://ap16.lightning.force.com/services/apexrest/createAccount/	
    @HttpPost									// we have structured the endpoint url for post method only means request data will be in body & not in header. If data is requested in url then we write @HttpGET
    Global static String InvokeForResponse(String name, String phone, String industry){      //this will fetch data from body
        System.JSONGenerator js = JSON.createGenerator(true);    // Serialization
        js.writeStartObject();
        try{
            Account acc = new Account();
            acc.Name = name;
            acc.Phone = phone;
            acc.Industry = industry;
            insert acc;
            js.writeStringField('Status : ', 'Success');
            js.writeStringField('AccountId : ', acc.Id);
        }
        catch(Exception e){
            js.writeStringField('Status : ', 'Failed');
            js.writeStringField('Error Message : ', e.getMessage());
        }
        js.writeEndObject();
        String Result = js.getAsString();         // serialized string
        return Result;                            // returned the serialized data to 3rd party
    }
    @HttpGet
    global static String Invoke(){
        RestRequest request = RestContext.request; //This will get the data from the link after the ?
        System.debug('request :::::::> '+request);
        System.debug('request.params :::::::> '+request.params);
        Map<String, String> urlmap = request.params; // This Map will store all the parameters with key value pair in the map
        System.debug('urlmap :::::::> '+urlmap);
        System.JSONGenerator js = JSON.createGenerator(true);
        js.writeStartObject();
        try{
            Account acc = new Account();
            acc.name = urlmap.get('name');
            acc.Phone = urlmap.get('phone');
            acc.Industry = urlmap.get('industry');
            insert acc;
            js.writeStringField('Status : ', 'Success');
            js.writeStringField('AccountId : ', acc.Id);    
        }
        catch(Exception e){
            js.writeStringField('Status : ', 'Failed');
            js.writeStringField('Error Message : ', e.getMessage());    
        }
        js.writeEndObject();
        String Results = js.getAsString();
        system.debug('js.getAsString ::::::> '+js.getAsString());
        system.debug('Results ::::::> '+js.getAsString());
        return Results;
    }
}

/*
*****************HTTPPost***************************
URL Header : /services/apexrest/createAccount/
body : {"name":"Demo123","phone":"8983531705","industry":"Banking"}
{"name":"RestResourceDemoAccount","phone":"8983531705","industry":"Banking"}

*****************HTTPGet***************************
URL Header : https://ap16.lightning.force.com/services/apexrest/createAccount/?&name=ABC LLC&phone=8983531705&industry=Banking
*/