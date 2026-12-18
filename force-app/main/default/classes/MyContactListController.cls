public class MyContactListController {

@AuraEnabled
    public static List<Contact> getContactList(Id recId){
        List<Contact> conList = [Select id, LastName, AccountId from Contact where Id =: recId];
        return conList;
    }
}