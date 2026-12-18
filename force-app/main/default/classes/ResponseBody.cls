/*
ResponseBodyWrapperDemo class will be utilizing this wrapper

{
   "Status":"200",
   "Message":"Order Items are successfully created in the External System with next Data.",
   "OrderNumber":"00000100",
   "OrderItems":[
      {
         "ExternalOrderId":"ORDER-IT-145237",
         "Name":"Screen size 21 inch",
         "Family":"Hardware",
         "SKU":"card-rts-21",
         "OrderDate":"1547250828000"
      },
      {
         "ExternalOrderId":"ORDER-IT-612753",
         "Name":"Full HD Screen with 51 inch",
         "Family":"Hardware",
         "SKU":"card-rtp-51",
         "OrderDate":"1547250828000"
      }
   ]
}

*/

public class ResponseBody {
	public string Status;
    public string Message;
    public string OrderNumber;
    public List<OrderItem> OrderItems;
    
    public class OrderItem{
        public string ExternalOrderId;
        public string Name;
        public string Family;
        public string OrderDate;
    }
}