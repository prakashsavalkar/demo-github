trigger QuoteTrigger on Quote (after insert, after Update) {
    if(Trigger.isAfter && Trigger.isUpdate){
            Set <Id> quoteId = new Set<Id>();
                for(Quote que : Trigger.new){                   //1
                    quoteId.add(que.OpportunityId);
                }
                List <Opportunity> Opp = [select id, Amount, (select id, TotalPrice from Quotes) from Opportunity where Id in:quoteId];
                Decimal total = 0;
                Map<Id, Decimal> mapOfQuoteWithTotalSum = new Map<Id, Decimal>();   //this Map will store the mapping of QuoteId & total
                    for(Opportunity oppSelect:Opp){             //2
                        for(Quote qt:oppSelect.Quotes){
                            total = total + qt.TotalPrice;
                        }
                        mapOfQuoteWithTotalSum.put(oppSelect.id, total);
                    }
                    List<Opportunity> oppToUpdate = new List<Opportunity>();
                        for(Opportunity opp2 : Opp){            //3
                            opp2.Amount=mapOfQuoteWithTotalSum.get(opp2.id);
                            oppToUpdate.add(opp2);
                        }
                        if(!oppToUpdate.isEmpty()){
                            update oppToUpdate;
                        }
            }
}