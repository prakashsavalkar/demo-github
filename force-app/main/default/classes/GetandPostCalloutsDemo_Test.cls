@isTest
public class GetandPostCalloutsDemo_Test {
    @isTest
    static void testGetCallout(){
        StaticResourceCalloutMock mock = new StaticResourceCalloutMock();  				// Create the mock response based on a static resource
        mock.setStaticResource('GetAnimalResource');
        mock.setStatusCode(200);
        mock.setHeader('Content-Type', 'application/json;charset=UTF-8');
        Test.setMock(HttpCalloutMock.class, mock);						   				// Associate the callout with a mock response
        HttpResponse result = GetandPosTCalloutsDemo.makeGetCallout();	   				// Call method to test	
        System.assertNotEquals(null, result, 'The callout returned a null response.'); 	// Verify mock response is not null
        System.assertEquals(200, result.getStatusCode(), 'The status code is not 200.');// Verify status code
        System.assertEquals('application/json;charset=UTF-8', result.getHeader('Content-Type'), 'The content type value is not expected.'); // Verify content type 
        Map<String, Object> mapResult = (Map<String, Object>) json.deserializeUntyped(result.getBody());
        List<Object> animals = (List<Object>) mapResult.get('animals');
        System.assertEquals(3, animals.size(), 'The array should only contain 3 items..!'); // Verify the array contains 3 items 
    }
    @isTest 
    static void testPostCallout() {
        Test.setMock(HttpCalloutMock.class, new PostHttpCalloutMock_test()); // Set mock callout class
        HttpResponse response = GetandPosTCalloutsDemo.makePostCallout();        // This causes a fake response to be sent from the class that implements HttpCalloutMock. 
        String contentType = response.getHeader('Content-Type');       // Verify that the response received contains fake values
        System.assert(contentType == 'application/json');
        String actualValue = response.getBody();
        System.debug(response.getBody());
        String expectedValue = '{"animals": ["majestic badger", "fluffy bunny", "scary bear", "chicken", "mighty moose"]}';
        System.assertEquals(expectedValue, actualValue);
        System.assertEquals(200, response.getStatusCode());
    }
}