public class MillicescondsSinceEpoch {
    private static final String INTEGRATION_NAME1 = 'LinkedIn_Content_ICRR';
    private static final String INTEGRATION_NAME2 = 'LinkedIn_New_Follower';
    private static final String INTEGRATION_NAME3 = 'LinkedIn_Page_Views';
    private static final String INTEGRATION_NAME4 = 'LinkedIn_CustomButtonClicks';
    private static final String INTEGRATION_NAME5 = 'LinkedIn_Number_of_Post';
    
    public static Long covert_to_MillicescondsSinceEpoch(Date dt){
        Datetime dateTimeToConvert = dt;
        Long millisecondsSinceEpoch = dateTimeToConvert.getTime();
        System.debug('Milliseconds since epoch for '+dateTimeToConvert+' : ' + millisecondsSinceEpoch);  
        return millisecondsSinceEpoch;
    }
    
    public static void getLinkedInData() {
        Map<String, String> queryParam = new Map<String, String>();
		Map<String, String> queryParam1 = new Map<String, String>();        
        Date currentDate = System.today();
        date timeRangeStart;
        date timeRangeEnd;
        if(currentDate == currentDate.toStartOfMonth()){
            timeRangeStart = (currentDate-1).toStartOfMonth();
            timeRangeEnd = currentDate;
        }
        else{
            timeRangeStart = currentDate.toStartOfMonth();
            timeRangeEnd = currentDate;
        }
        Long startDate = covert_to_MillicescondsSinceEpoch(timeRangeStart);  
        Long endDate = covert_to_MillicescondsSinceEpoch(timeRangeEnd);
        String timeinterval = 'timeIntervals=(timeRange:(start:'+startDate+',end:'+endDate+'))';
        //   &timeIntervals.timeRange.start=1706745600000&timeIntervals.timeRange.end=1709510400000
        String timeinterval1 = 'timeIntervals.timeRange.start='+startDate+'&timeIntervals.timeRange.end='+endDate;
        queryParam.put('timeIntervals', timeinterval);
        queryParam1.put('timeIntervals', timeinterval1);
        String LinkedIn_Content_ICRR = DynamicIntegrationHandler.makeDynamicCallout(INTEGRATION_NAME1, queryParam);
        String LinkedIn_New_Follower = DynamicIntegrationHandler.makeDynamicCallout(INTEGRATION_NAME2, queryParam);
        String LinkedIn_Page_Views = DynamicIntegrationHandler.makeDynamicCallout(INTEGRATION_NAME3, queryParam);
     	String LinkedIn_CustomButtonClicks = DynamicIntegrationHandler.makeDynamicCallout(INTEGRATION_NAME4, queryParam1);
        String LinkedIn_Number_of_Post = DynamicIntegrationHandler.makeDynamicCallout(INTEGRATION_NAME5, null);
        System.debug('DynamicIntegrationHandler LinkedIn_Content_ICRR Response ==> '+LinkedIn_Content_ICRR);
        System.debug('DynamicIntegrationHandler LinkedIn_New_Follower Response ==> '+LinkedIn_New_Follower);
        System.debug('DynamicIntegrationHandler LinkedIn_Page_Views Response ==> '+LinkedIn_Page_Views);
     	System.debug('DynamicIntegrationHandler LinkedIn_CustomButtonClicks Response ==> '+LinkedIn_CustomButtonClicks);
        System.debug('DynamicIntegrationHandler LinkedIn_Number_of_Post Response ==> '+LinkedIn_Number_of_Post);
    }
}