public class somnathDeserializeUsingWrapperclass {

    public static void methodsom(){
        String jstring = '[{"Name":"CRM Global Solutions","Phone":"6523897415","Rating":"Hot","Contactss":[{"LastName":"Ram","Phone":"9689538585"},{"LastName":"Shyam","Phone":"8983531705"}]},{"Name":"KPT Global Solutions","Phone":"6500890015","Rating":"Hot","Contactss":[{"LastName":"Seeta","Phone":"9850828686"},{"LastName":"Geeta","Phone":"9326932726"}]}]';
        List<WrapperPostalCode> myconList = (List<WrapperPostalCode>) json.deserialize(jstring, List<WrapperPostalCode>.class);
        for(WrapperPostalCode wr : myconList){
            system.debug('contacts  ===  '+wr);
        }
    }
    
    public class WrapperPostalCode{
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