public class TestTriggerFuture {
   @Future 
   public static void method(String recList){
   
       List<PermissionSetAssignment> psaList = (List<PermissionSetAssignment>)Json.deserialize(recList,List<PermissionSetAssignment>.class);
       System.debug('PermissionSetAssignment in Future Method ==> '+psaList);
       try{
            upsert psaList;
        }catch(exception e){
            system.debug('exception caught' + e);
        }    
	}
}