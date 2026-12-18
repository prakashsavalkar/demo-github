Global class Fake_IndianPostalCode implements HttpCalloutMock{
    Global HttpResponse respond(HttpRequest request){
        String pincode = '411014';
        String endpoint = request.getEndpoint();
        String method = request.getMethod();
        System.assertEquals('https://api.postalpincode.in/pincode/'+ Pincode, endpoint);
        System.assertEquals('Get', method);
        HttpResponse response = new HttpResponse();
        response.setBody('Prakash');
        response.setStatusCode(200);
        return response;
    }
}