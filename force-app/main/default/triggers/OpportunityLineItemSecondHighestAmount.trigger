/*
When products are added to Opportunity then have to update product on opportunity with 2nd highest amount value 

Product 1 opp1 Aount 100
Product 2 opp1 Aount 80
Product 3 opp1 Aount 90        ***********  

Product 1 opp2 Aount 50        ***********
Product 2 opp2 Aount 20
Product 3 opp2 Aount 60        

*/


trigger OpportunityLineItemSecondHighestAmount on OpportunityLineItem (after insert, after delete) {
    if(Trigger.isInsert && Trigger.isAfter){
        OLISecondHighestAmountHandler.doAfterInsert(trigger.new);
    }
    
    if(Trigger.isDelete && Trigger.isAfter){
        OLISecondHighestAmountHandler.doAfterDelete(trigger.old);
    }
}