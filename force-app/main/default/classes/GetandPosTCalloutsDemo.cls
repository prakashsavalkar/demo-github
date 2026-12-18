public class GetandPosTCalloutsDemo {
    public static HttpResponse makeGetCallout(){
        HTTP h = new HTTP();
        HTTPRequest request = new HTTPRequest();
        HTTPResponse response = new HTTPResponse();
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('GET');
        response = h.send(request);
        if(response.getStatusCode() == 200){         //If the request is successful, parse the JSON response.
            Map<String, Object> results = (Map<String, Object>) json.deserializeUntyped(response.getBody()); // Deserializes the JSON string into collections of primitive data types.
            List<Object> animals = (List<Object>) results.get('animals');                // Cast the values in the 'animals' key as a list
            System.debug('Recieved the following animals ====== :');
            for(Object a : animals){
                system.debug(a);
            }
        }
        return response;
    }
    public static HttpResponse makePostCallout(){
        HTTP h = new HTTP();
        HTTPRequest request = new HTTPRequest();
        HTTPResponse response = new HTTPResponse();
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody('{"name":"Hairy Rabbit"}');
        response = h.send(request);
        if(response.getStatusCode() != 201){
            System.debug('The status code returned was not expected: ' + response.getStatusCode() + ' ' + response.getStatus());
        }
        else{
            //system.debug(response.getBody());
           Map<String, Object> result = (Map<String, Object>) json.deserializeUntyped(response.getBody());
            List<Object> animals = (List<Object>) result.get('animals');
            System.debug('Recieved the following animals ====== :');
            for(Object a : animals){
                system.debug(a);
            
        }
    }
        return response;
}
}