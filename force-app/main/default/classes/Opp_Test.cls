@isTest
public class Opp_Test {
    @testSetup
    public  static  void oppClosedTest(){
 
        opportunity op = new opportunity();
        op.name = 'test';
        op.CloseDate = system.today()+3;
        op.StageName = 'Prospect';
        
	}
}