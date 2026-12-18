@RestResource(urlmapping ='/getAccount/*')
Global class RestResource_Get_Respond_Data_Multiple {
@HttpGet
    Global static String Respond_Data_From_SF(){
        RestRequest request = RestContext.request;
        Map<String, String> urlMap = request.params;
        System.JSONGenerator js = JSON.createGenerator(true);
        js.writeStartObject();
        String requestedCity = urlMap.get('city');
        for(Account acc : [Select name, BillingCity from account where BillingCity =: requestedCity]){
        js.writeStringField('Account Name :', acc.Name);
        js.writeStringField('Account Id :', acc.Id);    
        }
        js.writeEndObject();
        String result = js.getAsString();
        return result;
    } 
}