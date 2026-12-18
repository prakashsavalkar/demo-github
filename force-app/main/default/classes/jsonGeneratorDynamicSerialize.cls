public class jsonGeneratorDynamicSerialize {
    public static void createJSON(String Nomenclature, String MobileNo, String Sector){
        system.JSONGenerator js = json.createGenerator(true);   // Create Generator
        js.writeStartObject();									// Start writing to JSON	
        try{
        Account acc = new Account();
            acc.Name = Nomenclature;
            acc.Phone = MobileNo;
            acc.Industry = Sector;
            Insert acc;
            js.writeStringField('Status', 'Success');          // Write/Adding custom field JSON  
            js.writeIdField('AccountIds', acc.id);
            js.writeStringField('Message', 'Account Created Successfully..!'); // Write/Adding custom message to JSON
            js.writeNumberField('Code', 100);    
        }
        catch(Exception e){
            js.writeStringField('Status', 'Failed');
            js.writeStringField('Message', e.getMessage());
            js.writeNumberField('Code', 200);
        }
        js.writeEndObject();									// End Writing to JSON
        String Result = js.getAsString();						// Get the final output JSON
        system.debug('JSON File is === '+Result);				// See the pretty JSON structure
    }
}
/* Invoke Created JSON Thru single Input
jsonGeneratorDynamicSerialize.createJSON('ABC Co-Operation','5289637415','Agriculture');*/

/* ********************Created JSON using bulk input****************************
public class jsonGeneratorDynamicSerialize {
    public static void createJSON(List<Account> accList){
        system.JSONGenerator js1 = json.createGenerator(true);   // Create Generator
        js1.writeStartObject();                                    // Start writing to JSON    
        for(Account act : accList){
        try{
        Account acc = new Account();
            acc.Name = act.name;
            acc.Phone = act.phone;
            acc.Industry = act.industry;
            Insert acc;
            js1.writeStringField('Status', 'Success');          // Write/Adding custom field JSON  
            js1.writeIdField('AccountIds', acc.id);
            js1.writeStringField('Message', 'Account Created Successfully..!'); // Write/Adding custom message to JSON
            js1.writeNumberField('Code', 100);    
        }
        catch(Exception e){
            js1.writeStringField('Status', 'Failed');
            js1.writeStringField('Message', e.getMessage());
            js1.writeNumberField('Code', 200);
        }
            }
        js1.writeEndObject();                                    // End Writing to JSON
        String Result = js1.getAsString();                        // Get the final output JSON
        system.debug('JSON File is === '+Result);                // See the pretty JSON structure
    }
}
 
Invoking 
List<Account> accList = new List<Account>();
for(Integer i=1; i<=10; i++){
    Account acc = new Account();
    if(i!=5){
    acc.name = 'TestJsonAccount '+i;
        }
    acc.phone = '96895385'+i;
    acc.industry = 'Salesforce Developement';
    accList.add(acc);
}
jsonGeneratorDynamicSerialize.createJSON(accList);
*/