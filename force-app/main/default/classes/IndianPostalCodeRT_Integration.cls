public class IndianPostalCodeRT_Integration {
    Public String Pincode {set;get;}
    Public List<String> Places {set;get;}
    
    public static void GetPostalDetailsone(String Pincode){
        List<String> Places = new List<String>();
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        req.setMethod('GET');
        req.setEndpoint('callout:PostalAPI/'+Pincode);
        req.setTimeout(120000);
        
        Long startTime = System.currentTimeMillis();
        res = http.send(req);
        Long endTime = System.currentTimeMillis();
        Long durationInMilliseconds = endTime - startTime;
        System.debug('Callout duration: ' + durationInMilliseconds + ' milliseconds');
        
        
        String recData = res.getBody();
      	System.debug('recData :::::::::::> '+recData);
        List<String> PostOffice = new List<String>();
        List<PostalWrapper.PostOffice> postOffList = new List<PostalWrapper.PostOffice>(); 
        Map<String, List<PostalWrapper.PostOffice>> postOffMap = new Map<String, List<PostalWrapper.PostOffice>>();
        Map<String, String> poMap = new Map<String, String>();
        List<PostOffice__c> PostOfficeList = new List<PostOffice__c>();
        List<PostalWrapper> po = (List<PostalWrapper>)JSON.deserialize(recData, List<PostalWrapper>.class);
		System.debug('PostalWrapper Response ' + po);
        for(PostalWrapper pw : po){
            postOffMap.put(Pincode, pw.PostOffice);
        System.debug('PostalWrapper PostOffice ' + pw.PostOffice);
            for(PostalWrapper.PostOffice pl : pw.PostOffice){
                System.debug('Name ===> '+pl.Name);
                poMap.put('Name', pl.Name);
                poMap.put('Description', pl.Description);
                poMap.put('PINCode', pl.PINCode);
                poMap.put('BranchType', pl.BranchType);
                poMap.put('DeliveryStatus', pl.DeliveryStatus);
                poMap.put('Circle', pl.Circle);
                poMap.put('District', pl.District);
                poMap.put('Division', pl.Division);
                poMap.put('Region', pl.Region);
                poMap.put('State', pl.State);
                poMap.put('Country', pl.Country);
                PostOffice.add(pl.Name);
                PostOffice.add(pl.Description);
                PostOffice.add(pl.PINCode);
                PostOffice.add(pl.BranchType);
                PostOffice.add(pl.DeliveryStatus);
                PostOffice.add(pl.Circle);
                PostOffice.add(pl.District);
                PostOffice.add(pl.Division);
                PostOffice.add(pl.Region);
                PostOffice.add(pl.State);
                PostOffice.add(pl.Country);
                
                PostOffice__c pol = new PostOffice__c();
                pol.Name__c = pl.Name;
                pol.Description__c = pl.Description;
                pol.PINCode__c = pl.PINCode;
                pol.BranchType__c = pl.BranchType;
				pol.DeliveryStatus__c = pl.DeliveryStatus; 
                pol.Circle__c = pl.Circle;
                pol.District__c = pl.District;
                pol.Division__c = pl.Division;
                pol.Region__c = pl.Region;
                pol.State__c = pl.State;
                pol.Country__c = pl.Country;
                PostOfficeList.add(pol);
            }
        }
        system.debug('PostOffice poMap 111 ==> '+poMap);
        system.debug('PostOffice PostOffice List 222 ==> '+PostOffice);
        system.debug('PostOffice Records to Insert 333 ==> '+PostOfficeList);
        system.debug('postOffMap Map 444 ==> '+postOffMap);
        if(!PostOfficeList.isEmpty()){
           insert PostOfficeList;
        }
        
        JSONParser parser = JSON.createParser(recData);
        while(parser.nextToken() != null){
            if(parser.getText() == 'Name'){
                parser.nextToken();
                Places.add(parser.getText());
            }
        }  
        System.debug('Recieved Json : recData ==> ' +recData);
        System.debug('This Pincode has '+Places.size()+ ' Places Associated with it and below are the names..!' );
        for(String str : Places){
            System.debug(str);
        }
     /*   List<PlaceWrapper> gotData = new List<PlaceWrapper>();
        	PlaceWrapper pw = new PlaceWrapper();*/
        	
        
    }
    
    public class PlaceWrapper{
       Public String name;
    }
    
    
    
    
    public static void GetPostalDetails(){
        List<String> Places = new List<String>();
        String endpoint = 'https://api.postalpincode.in/pincode/411014';
        Http p = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint(endpoint);
        request.setMethod('GET');
        HttpResponse response = new HttpResponse();
        response = p.send(request);
        String body = response.getBody();
        System.JSONParser jp = JSON.createParser(body);
        while(jp.nextToken() != null){
            if(jp.getText() == 'Name'){
                jp.nextToken();
                Places.add(jp.getText());
            }
        }
        System.debug('This Pincode has '+Places.size()+ ' Places Associated with it and below are the names..!' );
        for(String str : Places){
            System.debug(str);
        }
        
    }
    public static void GetPostalDetails(String Pincode){
        List<String> Places = new List<String>(); 
        String endpoint = 'https://api.postalpincode.in/pincode/'+ Pincode;
        Http p = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint(endpoint);
        request.setMethod('GET');
        HttpResponse response = new HttpResponse();
        response = p.send(request);
        String body = response.getBody();
        System.JSONParser jp = JSON.createParser(body);
        while(jp.nextToken() != null){
            if(jp.getText() == 'Name'){
                jp.nextToken();
                Places.add(jp.getText());
            }
        }
       /*Map<String, Object> deserialized = (Map<String, Object>)JSON.deserializeUntyped(body);
	List<Map<String, Object>> data = new List<Map<String, Object>>();
	for (Object instance : (List<Object>)deserialized.get('data'))
    	data.add((Map<String, Object>)instance);*/
        System.debug('This Pincode has '+Places.size()+ ' Places Associated with it and below are the names..!' );
        for(String str : Places){
            System.debug(str);
        }
    }
    
    public static void GetAddressAsperKeytheuGeoAPIFI(String searchKey){
        List<String> Places = new List<String>();
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        req.setMethod('GET');
        req.setEndpoint('https://api.geoapify.com/v1/geocode/autocomplete?text='+searchKey+'&format=json&apiKey=e28a6b93a0e24c3a911b9810897bfd66');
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
    }
}


/*Postal PIN Code API

Postal PIN Code API allows developers to get details of Post Office by searching Postal PIN Code or Post Office Branch Name of India.



It has following format:


1. Get Post Office(s) details search by Postal PIN Code


GET https://api.postalpincode.in/pincode/{PINCODE}

2.Get Post Office(s) details search by Post Office branch name


GET https://api.postalpincode.in/postoffice/{POSTOFFICEBRANCHNAME}


Postal PIN Code API returns the response in JSON format. "Status" field in response is set to SUCCESS or ERROR, "Message" field will return message against the request and "PostOffice" field will return data.


Example 1 (Search by Postal PIN Code):

To get details of a PIN Code (110001), use following query

https://api.postalpincode.in/pincode/110001



Response For Valid PIN Codes:


{
   "Message":"Number of Post office(s) found: 21",
   "Status":"Success",
   "PostOffice":[
      {
         "Name":"Baroda House",
         "Description":"",
         "BranchType":"Sub Post Office",
         "DeliveryStatus":"Non-Delivery",
         "Circle":"New Delhi",
         "District":"Central Delhi",
         "Division":"New Delhi Central",
         "Region":"Delhi",
         "State":"Delhi",
         "Country":"India"
      }
   ]
}

Response For Invalid PIN Codes or Error messages:


{	
   "Message":"No records found",
   "Status":"Error",
   "PostOffice":null
}
*/


/*
				
*/