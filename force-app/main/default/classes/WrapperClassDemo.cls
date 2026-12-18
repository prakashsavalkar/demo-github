public class WrapperClassDemo {
    
    public static void methodss(){
        
        /*String empName = 'emp1';
        String city = 'Pune';
        String gender = 'Male';*/
        Map<String,String> wrapperMap = new Map<String,String>();
        wrapperMap.put('EmployeeName', 'Emp1');
        wrapperMap.put('EmployeeCity', 'Pune');
        wrapperMap.put('EmployeeGender', null);
        
        List<wraperclass> wc = new List<wraperclass>();
        
            wraperclass obj = new wraperclass();
            obj.Record_Name = wrapperMap.get('EmployeeName');
            obj.Record_City = wrapperMap.get('EmployeeCity');
            obj.Record_Gender = wrapperMap.get('EmployeeGender');
            wc.add(obj);
        
        System.debug('wc==============='+wc);
        for(wraperclass ww : wc){
            system.debug('Wrapper Class Records ==> '+ww);
        }
    }
    
    
    
    public class wraperclass {
        public string Record_Name;
        public string Record_City;
        public string Record_Gender;
    }
}