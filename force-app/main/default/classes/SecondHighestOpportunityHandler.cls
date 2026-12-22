public with sharing class SecondHighestOpportunityHandler {
    //This method is to update the second highest opportunity amount on the opportunity record based on the opportunity line items related to that opportunity.    
    public Static void secondHighestOppAmount(List<OpportunityLineItem> oliList){
        if(oliList.isEmpty()){
            return;
        }
        //Get all the opportunity ids from the opportunity line items list
        Set<Id> oppIds = new Set<Id>();
        for(OpportunityLineItem oli : oliList){
            if(oli.OpportunityId != null){
                oppIds.add(oli.OpportunityId);
            }
        }
        //Query all the opportunity line items related to the opportunity ids and order them by TotalPrice in descending order
        Map<Id, List<OpportunityLineItem>> oppvsOliMap = new Map<Id, List<OpportunityLineItem>>();
        for(OpportunityLineItem oli : [Select Id, OpportunityId, TotalPrice from OpportunityLineItem where OpportunityId in : oppIds order by TotalPrice Desc]){
            if(oppvsOliMap.containsKey(oli.OpportunityId)){
                oppvsOliMap.get(oli.OpportunityId).add(oli);
            }
            else {
                oppvsOliMap.put(oli.OpportunityId, new List<OpportunityLineItem>{oli});
            }
        }
        
        List<Opportunity> oppListToUpdate = new List<Opportunity>();
        //Iterate through the map and get the second highest opportunity line item amount and update it on the opportunity record
        for(Id ids : oppvsOliMap.keySet()){
            List<OpportunityLineItem> allOliList = oppvsOliMap.get(ids);
            if(!oliList.isEmpty() && oliList.size() >= 2){
                Opportunity opp = new Opportunity();
                opp.Id = ids;
                opp.Product_Second_Highest_Amount__c = allOliList[1].TotalPrice;
                oppListToUpdate.add(opp);
            }
        }
        //Update the opportunity records with the second highest opportunity line item amount
        if(!oppListToUpdate.isEmpty()){
            update oppListToUpdate;
        }

    }
}