@isTest
//This interface is used to send a fake responses when Testing Http callouts which has only one method respond(request);
global class PostHttpCalloutMock_test implements HttpCalloutMock {
    global HttpResponse respond(HttpRequest request){
        //Create a fake response
        HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json');
        response.setBody('{"animals": ["majestic badger", "fluffy bunny", "scary bear", "chicken", "mighty moose"]}');
        response.setStatusCode(200);
        return response;
    }
}