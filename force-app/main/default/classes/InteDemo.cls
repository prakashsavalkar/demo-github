public class InteDemo {
    public Static HttpResponse postCallout(){
        String endpoint = '';
        String username = '';
        string password = '';
        HttpRequest request = new HttpRequest();
        request.setEndpoint(endpoint);
        request.setMethod('Post');
        request.setHeader('Content-Type', 'application/json:Charset=UTF-8');
        String body = '{"name":"abc Corp","Phone":"654987321"}';
        request.setBody(body);
        HttpResponse response = new HttpResponse();
        Http p =new http();
        response = p.send(request);
        if(response.getStatusCode() != 201){
            System.debug('There was a problem while sending the Data '+response.getStatus()+' & Status Code is '+response.getStatuscode());
        }
        else {
            Map<String, Object> result = (Map<String, Object>) json.deserializeUntyped(response.getBody());
            List<Object> values = (List<Object>) result.get('values');
            for(Object obj : values){
                System.debug('Values are '+obj);
            }
        }
        return response;
    }
}