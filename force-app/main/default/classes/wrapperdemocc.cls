public class wrapperdemocc {
    public static void demoWrapperMethod(){
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        req.setMethod('GET');
        req.setEndpoint('callout:PostalAPI/441205');
        res = h.send(req);
        String responseBody = res.getBody();
        List<Object> postalMap = (List<Object>)JSON.DeserializeUntyped(responseBody);
        System.Debug('postalMap =====> '+postalMap);
        List<Object> PostOffceList = new List<Object>();
        for(Object obj : postalMap){
            Map<String, Object> poMap = (Map<String, Object>) obj;  
            list<object>objlist=(list<object>)poMap.get('PostOffice');
            System.debug('objlist +++++++++++ '+objlist);
            for(Object poccc : objlist){
            	PostOffceList.add(poccc);
        	}
        }
        
        List<String> postname = new List<String>();
        JSONParser jp = json.createParser(responseBody);
        while(jp.nextToken() != null){
            if(jp.getText() == 'Name'){
                jp.nextToken();
                postname.add(jp.getText());
            }
        }
        for(String st : postname){
        	system.debug('st :::::> '+st);    
        }
        List<PostalWrapp> pws = (List<PostalWrapp>) JSON.Deserialize(responseBody, List<PostalWrapp>.class);
        for(PostalWrapp pw : pws){
        	System.debug('Message :::::::::> '+pw.Message);
        	System.debug('Status :::::::::> '+pw.Status);
            for(PostalWrapp.PostOffice po : pw.PostOffice){
            	System.debug('Name :::::::::> '+po.Name);
                System.debug('Description :::::::::> '+po.Description);
                System.debug('BranchType :::::::::> '+po.BranchType);
                System.debug('DeliveryStatus :::::::::> '+po.DeliveryStatus);
                System.debug('Circle :::::::::> '+po.Circle);
                System.debug('District :::::::::> '+po.District);
                System.debug('Division :::::::::> '+po.Division);
                System.debug('Region :::::::::> '+po.Region);
                System.debug('Block :::::::::> '+po.Block);
                System.debug('State :::::::::> '+po.State);
                System.debug('Country :::::::::> '+po.Country);
                System.debug('Pincode :::::::::> '+po.Region);             
                System.debug('<::::::::::::::::::::::::::::::::::::::::::::> ');             
            }
			
        }
        
    }
    
    public static void jsonDemo(){
    List<Account> accList = [Select Id, Name, Rating, (Select Id, LastName from Contacts), (Select Id, Name, StageName from Opportunities) from Account where Id = '0012w000023CAl2AAG'];
    String accConOpp = JSON.serialize(accList);    
    System.debug('accConOpp :::::::::> '+accConOpp);    
	}
}


/*			Wrapper class

public class PostalWrapp 
			{
                public string Message;
                public string Status;
                public List<PostOffice> po;
                            public class PostOffice{
                                public string Name;
                                public string Description; 
                                public string BranchType; 
                                public string DeliveryStatus; 
                                public string Circle; 
                                public string District; 
                                public string Division; 
                                public string Region; 
                                public string Block; 
                                public string State; 
                                public string Country; 
                                public string Pincode;
                            }
                
                public static PostalWrapp parse(String json) {
                    return (PostalWrapp) System.JSON.deserialize(json, PostalWrapp.class);
                }
            }
*/