public with sharing class DemoLWCrecent {
    @AuraEnabled(cacheable=true)
    public static List<OpportunityLineItem> getOppLineItems(){
        // List<OpportunityLineItem> oppOliList = [SELECT Id, name, TotalPrice,  OpportunityId, Opportunity.Name, Opportunity.Account.Name, 
        //                                     Opportunity.ContactId, ProductCode, Product2Id, Product2.Name 
        //                                     FROM OpportunityLineItem ];

        List<OpportunityLineItem> oppOliList = [SELECT Id, name, TotalPrice,  OpportunityId, ProductCode, Product2Id,
                                                Opportunity.Name, Product2.Name, Opportunity.AccountId, Opportunity.Account.Name
                                                FROM OpportunityLineItem ];                                            
        return oppOliList;
    }
}