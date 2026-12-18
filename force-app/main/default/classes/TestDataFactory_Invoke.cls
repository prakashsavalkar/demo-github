public class TestDataFactory_Invoke {
    public static List<Account> AccountCreate(){
      List<Account> accList = new List<Account>();
        Account a = new Account();
        a.name = 'Its Demo';
        accList.add(a);
        if(!accList.isEmpty()){
            try{
            	insert accList;    
            }
            catch(DMLException ex){
                system.debug('Error while inserting Record ==> '+ex.getMessage());
            }
        }
        return accList;
    }
    
    public static void ContactCreate(Id accId){
        List<Account> act = AccountCreate();
        List<Contact> conList = new List<Contact>();
        Contact con = new Contact();
        con.AccountId = accId;
        con.LastName = 'Demo Contact';
        con.AccountId = act[0].Id;
        conList.add(con);
        if(!conList.isEmpty()){
            try{
                insert conList;
            }
            catch(DMLException ex){
                System.debug('Error while inserting Record ==> '+ex.getMessage());
            }
        }
    }
    
    public static void createOpportunity(Id accId){
        List<Opportunity> oppList = new List<Opportunity>();
        Opportunity opp = new Opportunity();
        opp.AccountId = accId;
        opp.StageName = 'Prospecting';
        opp.CloseDate = System.today()+15;
        opp.Name = 'Demo Opp';
        oppList.add(opp);
        if(!oppList.isEmpty()){
            try{
                insert oppList;
            }
            catch(DMLException e){
                System.debug('Error while inserting Record ==> '+e.getMessage());
            }
        }
    }
    
    public static void createOrder(Id accId, Id conId, Id oppId){
        List<Order> orderList = new List<Order>();
        Order o = new Order();
        o.AccountId = accId;
        o.BillToContactId = conId;
        o.OpportunityId = oppId;
        o.Status = 'Draft';
        o.EffectiveDate = System.today()+2;
        orderList.add(o);
        if(!orderList.isEmpty()){
            try{
                insert orderList;
            }
            catch(DMLException e){
                System.Debug('Error occured while inserting Record ==> '+e.getMessage());
            }
        }
    }
}

/*
TestDataFactory.createAccounts(true, 4);
      TestDataFactory.createContacts(true, 4);
      TestDataFactory.createOpportunity(true, 4);
*/