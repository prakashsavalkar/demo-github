public class demotriggerContactdeleteonAccountDel {
    public static void deleteContact(Id accId){
        List<Contact> conList = new List<Contact>();
        
        map<Id, Contact> mapCon = new map<Id, Contact>([Select id from contact where AccountId =: accId]);
        if(!mapCon.isEmpty()){
        	delete mapCon.values();    
        }
        
    }
}