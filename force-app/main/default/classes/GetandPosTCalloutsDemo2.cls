public class GetandPosTCalloutsDemo2 {
    public static HttpResponse GetCallout(String pin){
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:PostalAPI'+pin);
        request.setMethod('Get');
        HttpResponse response = new HttpResponse();
        Http p = new Http();
        response = p.send(request);
        if(response.getStatusCode() != 200){
            system.debug('There was problem ');
        }
        else{
            Map<String, Object> result = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
            System.debug('result::::::::> '+result); 
            list<Object> values = (list<Object>) result.get('values');
            for(object a: values)
                system.debug('a');
           System.debug(response.getBody()); 
        }
             
        return response;
    }
    
    public static HttpResponse PostCallout(){
        HttpRequest request = new HttpRequest();
        request.setEndpoint('endpoint');
        request.setMethod('Post');
        request.setHeader('Content-Type','application/json;charset=UTF-8');
        string body = '{"Name":"Acme Corporation","Phone":"555-555-5555","Website":"https://www.acme.com"}';
        request.setBody(body);
        HttpResponse response = new HttpResponse();
        Http p = new Http();
        response = p.send(request);
        if(response.getStatusCode() != 201){
            system.debug('There was problem ');
        }
        else{
            Map<String, Object> result = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
            list<Object> values = (list<Object>) result.get('values');
            for(object a: values)
                system.debug('a');
           //System.debug(response.getBody()); 
        }
             
        return response;
    }
}