public class jsonGeneratorQueryDataDynamicSerialize {
    public static void createJSON(){
        system.JSONGenerator js = json.createGenerator(true);   // Create Generator
        js.writeStartObject();									// Start writing to JSON	
        try{
            for(Account acc : [select name, phone from account where phone <> null]){
                js.writeStringField('Account Name', acc.name);
                js.writeStringField('Phone', acc.Phone);    
                js.writeStringField('Status', 'Success');          // Write/Adding custom field JSON  
                js.writeNumberField('Code', 100);    
            }
        }
        catch(Exception e){
            js.writeStringField('Status', 'Failed');
            js.writeNumberField('Code', 200);
        }
        js.writeEndObject();									// End Writing to JSON
        String Result = js.getAsString();						// Get the final output JSON
        system.debug('JSON File is === '+Result);				// See the pretty JSON structure
    }
}