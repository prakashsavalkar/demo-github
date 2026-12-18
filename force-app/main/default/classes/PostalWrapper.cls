public class PostalWrapper {

	public class PostOffice {
		public String Name;
		public String Description;
		public String PINCode;
		public String BranchType;
		public String DeliveryStatus;
		public String Circle;
		public String District;
		public String Division;
		public String Region;
		public String State;
		public String Country;
	}

	public String Message;
	public String Status;
	public List<PostOffice> PostOffice;

	
	public static PostalWrapper parse(String json) {
		return (PostalWrapper) System.JSON.deserialize(json, PostalWrapper.class);
	}
}