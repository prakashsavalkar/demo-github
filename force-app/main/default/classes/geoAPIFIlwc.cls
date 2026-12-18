public class geoAPIFIlwc {
    
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountsWithContacts() {
        return [SELECT Id, Name, (SELECT Id, Name, Email FROM Contacts) FROM Account Limit 5];
    }
    
    
	@AuraEnabled
    public static List<String> getAddressFromGeoAPI(String srchKey){
        List<String> Places = new List<String>();
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        req.setMethod('GET');
        req.setEndpoint('callout:geoAPINamedCredentials/'+'v1/geocode/autocomplete?text='+srchKey+'&format=json&apiKey=e28a6b93a0e24c3a911b9810897bfd66');
        res = http.send(req);
        String recData = res.getBody();
        system.debug('GetAddressAsperKeytheuGeoAPIFI ==> '+recData);
        System.JSONParser jp = JSON.createParser(recData);
        while(jp.nextToken() != null){
            if(jp.getText() == 'formatted'){
                jp.nextToken();
                Places.add(jp.getText());
            }
        }
        System.debug('This Pincode has '+Places.size()+ ' Places Associated with it and below are the names..!' );
        for(String str : Places){
            System.debug(str);
        }
        system.debug('Places ::::::> '+Places);
        try {
			return Places;
		} catch (Exception e) {
		    throw new AuraHandledException(e.getMessage());
		}
    }
}