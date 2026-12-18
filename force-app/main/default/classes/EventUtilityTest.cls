@isTest
public class EventUtilityTest {
	@isTest
    public static void testEventUtilityLen(){
        String res = EventUtility.eventPriority('IND');
        system.assertEquals(null, res);
    }
    @isTest
    public static void testHighPriority(){
        String res = EventUtility.eventPriority('CA');
        system.assertEquals('High', res);
    }
    @isTest
    public static void testMediumPriority(){
        String res = EventUtility.eventPriority('TX');
        system.assertEquals('Medium', res);
    }
}