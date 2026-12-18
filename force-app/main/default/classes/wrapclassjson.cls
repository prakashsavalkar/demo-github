/*Wrapper Class Demo*/
public class wrapclassjson {

    public static void methodss(){
        List<Account> accList = [Select id, name, rating, phone from account limit 5];
        List<wraperclass> wc = new List<wraperclass>();
        for(Account acc :accList ){
            wraperclass obj = new wraperclass();
            obj.Record_Name = acc.name;
            obj.record_phone = acc.phone;
            obj.record_rating = acc.rating;
            wc.add(obj);
        }
            System.debug('wc==============='+wc);
        for(wraperclass ww : wc){
            system.debug('Wrapper Class Records ==> '+ww);
        }
        
    }
    
    public class wraperclass {
        public string Record_Name;
         public string Record_Phone;
         public string Record_Rating;
    }
}