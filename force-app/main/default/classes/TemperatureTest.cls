@isTest
public class TemperatureTest {
	@isTest
    private static void warmTempTest()
    {
        Decimal res = Temperature.FtoC(70);
        system.assertEquals(20.11, res);
    }
}