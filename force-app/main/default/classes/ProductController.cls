public with sharing class ProductController {
    @AuraEnabled(cacheable=true)
    public static Product2 getProductInfo() {

        Product2 prodDet = [SELECT Id, Name, Price__c, Stock_Quantity__c FROM Product2 WITH USER_MODE LIMIT 1];
        
        if(prodDet != null){
            return prodDet;
        }
        
        return null;
    }
}