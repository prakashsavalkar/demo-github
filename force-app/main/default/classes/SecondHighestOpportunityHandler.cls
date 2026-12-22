public with sharing class SecondHighestOpportunityHandler {
        public Static void secondHighestOppAmount(List<OpportunityLineItem> oliList){
        if(oliList.isEmpty()){
            return;
        }
        
        Set<Id> oppIds = new Set<Id>();
        for(OpportunityLineItem oli : oliList){
            if(oli.OpportunityId != null){
                oppIds.add(oli.OpportunityId);
            }
        }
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
        
        for(Id ids : oppvsOliMap.keySet()){
            List<OpportunityLineItem> allOliList = oppvsOliMap.get(ids);
            if(!oliList.isEmpty() && oliList.size() >= 2){
                Opportunity opp = new Opportunity();
                opp.Id = ids;
                opp.Product_Second_Highest_Amount__c = allOliList[1].TotalPrice;
                oppListToUpdate.add(opp);
            }
        }
        
        if(!oppListToUpdate.isEmpty()){
            update oppListToUpdate;
        }

    }
}