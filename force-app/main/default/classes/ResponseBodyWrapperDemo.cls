public class ResponseBodyWrapperDemo {
    public static void WrapperDemo(String response){
        List<ResponseBody> responseBody = (List<ResponseBody>)System.JSON.deserialize(response, List<ResponseBody>.class);
        system.debug('responseBody ==> '+responseBody);
        for(ResponseBody rs : responseBody){
            System.debug('Message ====> '+rs.Message);
            System.debug('OrderNumber ====> '+rs.OrderNumber);
            System.debug('Status ====> '+rs.Status);
            System.debug('OrderItems ====> '+rs.OrderItems);
        }
    }
}

/*

13:07:07:026 USER_DEBUG [6]|DEBUG|Message ====> Order Items are successfully created in the External System with next Data.
13:07:07:026 USER_DEBUG [7]|DEBUG|OrderNumber ====> 00000100
13:07:07:026 USER_DEBUG [8]|DEBUG|Status ====> 200
13:07:07:026 USER_DEBUG [9]|DEBUG|OrderItems ====> (OrderItem:[ExternalOrderId=ORDER-IT-145237, Family=Hardware, Name=Screen size 21 inch, OrderDate=1547250828000], OrderItem:[ExternalOrderId=ORDER-IT-612753, Family=Hardware, Name=Full HD Screen with 51 inch, OrderDate=1547250828000])



ResponseBodyWrapperDemo.WrapperDemo('{"Status":"200","Message":"Order Items are successfully created in the External System with next Data.","OrderNumber":"00000100","OrderItems":[{"ExternalOrderId":"ORDER-IT-145237","Name":"Screen size 21 inch","Family":"Hardware","SKU":"card-rts-21","OrderDate":"1547250828000"},{"ExternalOrderId":"ORDER-IT-612753","Name":"Full HD Screen with 51 inch","Family":"Hardware","SKU":"card-rtp-51","OrderDate":"1547250828000"}]}');

responseBody ==> (
					ResponseBody:
								[
									Message=Order Items are successfully created in the External System with next Data., 
									OrderItems=(
												OrderItem:
                                                            [
                                                                ExternalOrderId=ORDER-IT-145237, 
                                                                Family=Hardware, 
                                                                Name=Screen size 21 inch, 
                                                                OrderDate=1547250828000
                                                            ], 
												OrderItem:
															[
																ExternalOrderId=ORDER-IT-612753, 
																Family=Hardware, 
																Name=Full HD Screen with 51 inch, 
																OrderDate=1547250828000
															]
												), 
									OrderNumber=00000100, 
									Status=200
								]
				 )

*/