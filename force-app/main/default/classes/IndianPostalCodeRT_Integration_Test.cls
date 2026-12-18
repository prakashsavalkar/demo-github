@isTest
public class IndianPostalCodeRT_Integration_Test {
    @isTest
    public static void testMe(){
        String pincode = '411014';
        Fake_IndianPostalCode data = new Fake_IndianPostalCode();
        Test.setMock(HttpCalloutMock.class, data);
        //IndianPostalCodeRT_Integration ind = new IndianPostalCodeRT_Integration();
        //ind.GetPostalDetails('411014');
        IndianPostalCodeRT_Integration.GetPostalDetails(pincode);
    }   
}