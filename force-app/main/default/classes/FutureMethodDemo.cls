/* Calculate Case Origin on Account object Thru future method. */
public class FutureMethodDemo {
    @Future
    public static void countCaseBasedOnOrigin(List<Id> accIds){
        List<Account> accList = [select id, name, Case_Through_Email__c, Case_Through_Phone__c, Case_Through_Web__c,
                                 (Select id, origin from Cases)
                                 from Account where Id IN : accIds];
        for(Account acc : accList){
            integer Email=0, Phone=0, Web=0;
            for(Case ca : acc.Cases){
                if(ca.Origin == 'Email'){
                    Email++;
                }else if(ca.Origin == 'Phone'){
                    Phone++;
                }else if(ca.Origin == 'Web'){
                    Web++;
                }
            }
            acc.Case_Through_Email__c = Email;
            acc.Case_Through_Phone__c = Phone;
            acc.Case_Through_Web__c = Web;
        }
        if(!accList.isEmpty()){
            update accList;
        }
    }
}

/*Invoking Future Method
List<Id> accIds = new List<Id>();
for(Account act : [Select id, name from Account]){
    accIds.add(act.Id);
}
FutureMethodDemo.countCaseBasedOnOrigin(accIds);
*/