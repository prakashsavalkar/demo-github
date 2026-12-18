public class Complex_DeSerialize_Parser {
    
    public static void Simple_DeSerialize(){
        String jp = '{"Name":"DeSerialize Parser LLC", "Phone":"02027030285", "Rating":"Hot"}';
        Account A = (Account) json.deserialize(jp, Account.class);
        insert a;
    }
    public void Complex_DeSerialize(){
        String nm, ph, rat;
        String jstr = '{"Name":"DeSerialize Parser INC","Phone":"02027030286","Rating":"Hot"}';
        System.JSONParser jp =  json.createParser(jstr);
        while(jp.nexttoken() != null){
            if(jp.getText() == 'Name'){
                jp.nextToken();
                nm = jp.getText();
            }
            if(jp.getText() == 'Phone'){
                jp.nextToken();
                ph = jp.getText();
            }
            if(jp.getText() == 'Rating'){
                jp.nextToken();
                rat = jp.getText();
            }
        }
        Account acc = new Account();
        acc.Name = nm;
        acc.Phone = ph;
        acc.Rating = rat;
        insert acc;
    }
    public static void Complex_DeSerialize2(){
        String nm;
        List<String> areaList = new List<String>();
        String jsonString = '[{"Name":"9 DRD","Description":null,"BranchType":"Branch Post Office","DeliveryStatus":"Non-Delivery","Circle":"Maharashtra","District":"Pune","Division":"Pune City East","Region":"Pune","Block":"Pune City","State":"Maharashtra","Country":"India","Pincode":"411014"},{"Name":"Dukirkline","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Delivery","Circle":"Maharashtra","District":"Pune","Division":"Pune City East","Region":"Pune","Block":"Pune City","State":"Maharashtra","Country":"India","Pincode":"411014"},{"Name":"Vadgaon Sheri","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Non-Delivery","Circle":"Maharashtra","District":"Pune","Division":"Pune City East","Region":"Pune","Block":"Pune City","State":"Maharashtra","Country":"India","Pincode":"411014"},{"Name":"Viman nagar","Description":null,"BranchType":"Sub Post Office","DeliveryStatus":"Non-Delivery","Circle":"Maharashtra","District":"Pune","Division":"Pune City East","Region":"Pune","Block":"Pune","State":"Maharashtra","Country":"India","Pincode":"411014"}]';
        /*List<WrapperPostalCode> wrap = (List<WrapperPostalCode>) json.deserialize(jsonString, List<WrapperPostalCode>.class);
for(WrapperPostalCode wr : wrap){
System.debug('Area Name is ====== '+wr.name);
}*/
        system.JSONParser jparser = json.createParser(jsonString);
        while(jparser.nextToken() != null){
            if(jparser.getText() == 'Name'){
                jparser.nextToken();
                nm = jparser.getText();
                areaList.add(nm);
            }
        }
        for(String str : areaList){
            system.debug('Area Name ====== '+str);
        }
    }
    public static void Complex_DeSerialize3(){
        String jstring = '[{"Name":"CRM Global Solutions","Phone":"6523897415","Rating":"Hot","Contactss":[{"LastName":"Ram","Phone":"9689538585"},{"LastName":"Shyam","Phone":"8983531705"}]},{"Name":"KPT Global Solutions","Phone":"6500890015","Rating":"Hot","Contactss":[{"LastName":"Seeta","Phone":"9850828686"},{"LastName":"Geeta","Phone":"9326932726"}]}]';
        List<WrapperPostalCode> myconList = (List<WrapperPostalCode>) json.deserialize(jstring, List<WrapperPostalCode>.class);
        for(WrapperPostalCode wr : myconList){
            Account acc = new Account();
            acc.Name = wr.Name;
            
            for(Contactss csss : wr.Contactss){
                contact obj = new contact();
                obj.LastName = obj.LastName;
            }
        }
    }
    public class WrapperPostalCode{
       /* Public String Name;
        Public String Description;
        Public String BranchType;
        Public String DeliveryStatus;
        Public String Circle;
        Public String District;
        Public String Division;
        Public String Region;
        Public String Block;
        Public String State;
        Public String Country;
        Public String Pincode; */
        Public String Name;
        Public String Phone;
        Public String Rating;
        public List<Contactss> Contactss;
         
        
    }
    public class Contactss{
                Public String LastName;
                Public String Phone;
    }
   
    
}