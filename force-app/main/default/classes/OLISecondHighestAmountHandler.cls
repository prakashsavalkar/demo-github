public class OLISecondHighestAmountHandler {
    public static void doAfterInsert(List<OpportunityLineItem> new_OLI_List){
        calculateSecondHighest(new_OLI_List);
        updateSerialNumber(new_OLI_List);
        updateProdOnOpp(new_OLI_List);
    }
    
    public static void doAfterDelete(List<OpportunityLineItem> old_OLI_List){
        deleteSerialNumber(old_OLI_List);
    }
    
    public static void updateProdOnOpp(List<OpportunityLineItem> new_OLI_List){
        Set<Id> oppIds = new Set<Id>();
        Map<Id, String> oppMap = new Map<Id, String>();
        List<Opportunity> oppList = new List<Opportunity>();
        for(OpportunityLineItem line : new_OLI_List){
            if(line.opportunityId != null){
                oppIds.add(line.opportunityId);
            }
        }
        integer i = 0;
        for(OpportunityLineItem oli : [Select OpportunityId, Id, Name from OpportunityLineItem where OpportunityId in: oppIds]){
            i++;
            if(oppMap.containsKey(oli.OpportunityId)){
				oppMap.put(oli.OpportunityId, oppMap.get(oli.OpportunityId) + ', \n'+i+' '+oli.Name);
            }
            else{
                oppMap.put(oli.OpportunityId, i+' '+oli.Name);
            }
		}
       for(Opportunity opp : [Select Id, List_of_Products__c from Opportunity where id in: oppMap.keySet()]){
            opp.List_of_Products__c = oppMap.get(opp.Id);
            oppList.add(opp);
		} 
        if(!oppList.isEmpty()){
            update oppList;
        }
    }
    
    public static void deleteSerialNumber(List<OpportunityLineItem> old_OLI_List){
        system.debug('old_OLI_List :::::::::::> '+old_OLI_List);
        Set<Id> oppIds = new Set<Id>();
        for(OpportunityLineItem lineItem : old_OLI_List){
            if(lineItem.OpportunityId != null){
                oppIds.add(lineItem.OpportunityId);        
            }
        }
    }
    
    public static void updateSerialNumber(List<OpportunityLineItem> new_OLI_List){
        Set<Id> oppIds = new Set<Id>();
        Map<Id, List<Integer>> serialMap = new Map<Id, List<Integer>>();
        for(OpportunityLineItem lineItem : new_OLI_List){
            if(lineItem.OpportunityId != null){
                oppIds.add(lineItem.OpportunityId);        
            }
        }
        integer i = 1;
		for(OpportunityLineItem oli : [Select OpportunityId, Serial_No__c from OpportunityLineItem where OpportunityId in : oppIds]){
            if(!serialMap.containskey(oli.OpportunityId)){
                serialMap.put(oli.OpportunityId, new List<Integer>{1});
            }
            else{
                i++;
                serialMap.get(oli.OpportunityId).add(i);
            }
        }
       	List<OpportunityLineItem> opps = new List<OpportunityLineItem>();
        for(OpportunityLineItem opli : [Select OpportunityId, Serial_No__c from OpportunityLineItem where OpportunityId in : serialMap.keySet()]){
            List<Integer> intSerial = serialMap.get(opli.OpportunityId);
            String s1 = String.valueOf(intSerial);
            String s2 = s1.removeStart('(');
            String serialno = s2.removeEnd(')');
            opli.Serial_No__c = serialno;
            opps.add(opli);
        }
        if(!opps.isEmpty()){
        	update opps;    
        }
        
    }
    
    public static void calculateSecondHighest(List<OpportunityLineItem> new_OLI_List){
        Map<Id, Decimal> secondHighestProduct_Map = new Map<Id, Decimal>();
        Map<Id, List<OpportunityLineItem>> prodMap = new Map<Id, List<OpportunityLineItem>>();
        Set<Id> oppIds = new Set<Id>();
        for(OpportunityLineItem lineItem : new_OLI_List){
            if(lineItem.OpportunityId != null){
                oppIds.add(lineItem.OpportunityId);        
            }
        }   
        For(Opportunity opp : [select Id, (Select OpportunityId, TotalPrice from OpportunityLineItems order by TotalPrice DESC) from Opportunity
                               where Id in : oppIds])
        {
            if(!prodMap.containsKey(opp.Id))
            {
                prodMap.put(opp.Id, opp.OpportunityLineItems);
            }
        }
        
        For(OpportunityLineItem oppLineItem : new_OLI_List)
        {
            if(prodMap.containsKey(oppLineItem.OpportunityId))
            {
                List<OpportunityLineItem> oppLineItem_Record = prodMap.get(oppLineItem.OpportunityId);
                if(oppLineItem_Record.size() > 1){
                    if(!secondHighestProduct_Map.containsKey(oppLineItem_Record.get(1).OpportunityId))
                    {
                    secondHighestProduct_Map.put(oppLineItem_Record.get(1).OpportunityId, oppLineItem_Record.get(1).TotalPrice);        
                    }    
                }
            }
        }
        
        List<Opportunity> oppsList = new List<Opportunity>();
        for(id ids : secondHighestProduct_Map.keySet())
        {
            Opportunity opp = new Opportunity();
            opp.Id = ids;
            opp.Product_Second_Highest_Amount__c = secondHighestProduct_Map.get(ids);
            oppsList.add(opp);  
        } 
        if(!oppsList.isEmpty())
        {
            update oppsList;
        }
    }
}