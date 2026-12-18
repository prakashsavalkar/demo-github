public class PostalWrapp {
    public string Message;
    public string Status;
    public List<PostOffice> PostOffice;
    
    public class PostOffice {
        public string Name;
        public string Description; 
        public string BranchType; 
        public string DeliveryStatus; 
        public string Circle; 
        public string District; 
        public string Division; 
        public string Region; 
        public string Block; 
        public string State; 
        public string Country; 
        public string Pincode;
    }
    
}


/*
public static List<PostalWrapp> parse(String json) {
        return (List<PostalWrapp>) System.JSON.deserialize(json, List<PostalWrapp>.class);
    }
*/