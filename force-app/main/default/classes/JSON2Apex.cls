public class JSON2Apex {

	public String Message;
	public String Status;
	public List<PostOffice> PostOffice;

	public class PostOffice {
		public String Name;
		public String Description;
		public String BranchType;
		public String DeliveryStatus;
		public String Circle;
		public String District;
		public String Division;
		public String Region;
		public String State;
		public String Country;
	}

	
	public static List<JSON2Apex> parse(String json) {
		return (List<JSON2Apex>) System.JSON.deserialize(json, List<JSON2Apex>.class);
	}
}