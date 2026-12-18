trigger OpportunityLineItemTrigger on OpportunityLineItem (after delete, after insert) {
    if(Trigger.isdelete && Trigger.isAfter){
        Set<Id> oppIds = new Set<Id>();
        for(OpportunityLineItem oppLine : Trigger.Old){
            oppIds.add(oppLine.OpportunityId);
        }
        List<Opportunity> oppDelete = new List<Opportunity>();
        for(Opportunity opp : [Select id from Opportunity where id in:oppIds]){
            oppDelete.add(opp);
        }
        if(!oppDelete.isEmpty()){
            delete oppDelete;
        }
    }
    
    if(Trigger.isInsert && Trigger.isAfter){
      /*  System.debug('Trigger.New *********** '+Trigger.New);
        List<Quote> quoteRec = new List<Quote>();
        List<Asset> assetRec = new List<Asset>();
        Set<Id> oppId = new Set<Id>();
        for(OpportunityLineItem oppLine : Trigger.New){
            oppId.add(oppLine.OpportunityId);
            Quote q = new Quote();
            q.OpportunityId = oppLine.OpportunityId;
            q.Name = oppLine.Name;
            quoteRec.add(q);
            
            }
        List<Opportunity> accList = [Select Id, AccountId from Opportunity where Id in: oppId];
        for(OpportunityLineItem oppLine : Trigger.New){
            Asset a = new Asset();
            a.Name = oppLine.Name;
            a.Product2Id = oppLine.Product2Id;
            a.AccountId = oppLine.Opportunity.AccountId;
         //   a.ContactId = accList.Account.ContactId;
            assetRec.add(a);
        
        }

        
        if(!quoteRec.isEmpty()){
            insert quoteRec;
        }
       /* if(!assetRec.isEmpty()){
            insert assetRec;
        }*/
    }
}