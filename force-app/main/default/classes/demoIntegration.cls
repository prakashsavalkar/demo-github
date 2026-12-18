public class demoIntegration {
    public void postCall(){
        string endpoint = '';
        Http p = new Http();
        HttpRequest request = new HttpRequest();
        HttpResponse response = new HttpResponse();
        request.setEndpoint(endpoint);
        request.setMethod('Post');
        request.setHeader('Context-Type' , 'application/Json');
        response = p.send(request);
        string body = response.getBody();
        
        
    }
}