public class DeserializeJson {
    public static void demodeserializeUntyped(){
        String body = '[{"Message":"Number of pincode(s) found:4","Status":"Success","PostOffice":[{"Name":"9 DRD","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Non-Delivery","Circle":"Maharashtra","District":"Pune","Division":"Pune City East","Region":"Pune","Block":"Pune City","State":"Maharashtra","Country":"India","Pincode":"411014"},{"Name":"Dukirkline","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Delivery","Circle":"Maharashtra","District":"Pune","Division":"Pune City East","Region":"Pune","Block":"Pune City","State":"Maharashtra","Country":"India","Pincode":"411014"},{"Name":"Vadgaon Sheri","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Non-Delivery","Circle":"Maharashtra","District":"Pune","Division":"Pune City East","Region":"Pune","Block":"Pune City","State":"Maharashtra","Country":"India","Pincode":"411014"},{"Name":"Viman nagar","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Non-Delivery","Circle":"Maharashtra","District":"Pune","Division":"Pune City East","Region":"Pune","Block":"Pune","State":"Maharashtra","Country":"India","Pincode":"411014"}]}]';
        //Map<String, List<Object>> resJson = (Map<String, List<Object>>)JSON.deserializeUntyped(body);
        List<Object> resJson = (List<Object>) JSON.deserializeUntyped(body);
        System.debug('resJson ===> '+resJson);
        Map<String, String> poMap = new Map<String, String>();
        for(Object obj : resJson){
        	    
        }
    }
}