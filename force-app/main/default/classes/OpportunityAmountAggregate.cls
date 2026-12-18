public class OpportunityAmountAggregate {
    @InvocableMethod
    public static List<Decimal> updateAccRevenue(List<ID> ids)
    {
        List<Opportunity> oppList = [select accountid, Amount from opportunity where id = : ids[0]]; // retriving id & amount from the input opp
        List<Account> accList = [select AnnualRevenue from account where id = : oppList[0].accountid];// from input opp retriving its accounts anuual revenue amount
        List<Decimal> AnnualRevenueList = new List<Decimal>();
        accList[0].AnnualRevenue = accList[0].AnnualRevenue + oppList[0].Amount;
        update accList; 			// this will update the annual revenue field
        AnnualRevenueList.add(accList[0].AnnualRevenue);
        return AnnualRevenueList;  // this returned value is for flow
    }

}