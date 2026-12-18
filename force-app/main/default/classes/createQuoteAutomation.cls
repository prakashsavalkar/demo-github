public with sharing class createQuoteAutomation {
    @AuraEnabled(Cacheable=true)
    public static List<OpportunityLineItem> getOLIRecords(Id recid) {
        List<OpportunityLineItem> oli = [Select Id, OpportunityId, Name, Product2Id, Quantity, ListPrice, Description from OpportunityLineItem where OpportunityId =: recid];
        return oli;
    }
}