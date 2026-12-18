public class DynamicIntegrationHandler {
    
    public static String makeDynamicCallout(String integrationName, Map<String, String> parameters) {
        // Retrieve metadata record based on integrationName
        IntegrationMetadatas__mdt metadata = getMetadata(integrationName);
        
        if(metadata != null){
            
       /*     HttpRequest req = new HttpRequest();
            req.setEndpoint(metadata.Endpoint__c);
            req.setMethod(metadata.Method__c);   */
            
            String endpoint = metadata.Endpoint__c;
            String method = metadata.Method__c;
            
            
            
			// Add parameters to the request body or URL query params
            if (metadata.Method__c == 'POST' || metadata.Method__c == 'PUT') {
                // Add parameters to the request body
            } else if (metadata.Method__c == 'GET' || metadata.Method__c == 'DELETE') {
                if(parameters != null){
                	endpoint += parameters.get('timeIntervals');    
                }
                else{
                    endpoint = endpoint;
                }
                System.debug('Final Endpoint ==> '+endpoint);
            /*    req.setEndpoint(metadata.Endpoint__c+parameters.get('timeIntervals'));
                req.setHeader('LinkedIn-Version','202402');
        		req.setHeader('X-Restli-Protocol-Version','2.0.0'); */
            }
            
  /*          // Make HTTP callout
            Http http = new Http();
            HttpResponse res = http.send(req);
            
            // Handle response
            if (res.getStatusCode() == 200) {
                return res.getbody();
            } else {
                System.debug('Other code::::'+res.getStatusCode());
                return '';
                // Error handling
            }
			            */
            return endpoint;
        }
        
        return '';
    }
    
    private static IntegrationMetadatas__mdt getMetadata(String integrationName) {
        // Query metadata record based on integration name
        return [SELECT Id, Endpoint__c, Method__c FROM IntegrationMetadatas__mdt WHERE DeveloperName = :integrationName LIMIT 1];
    }
}