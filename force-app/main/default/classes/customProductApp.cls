public class customProductApp {
    @AuraEnabled
    public static List<Custom_Product__c> getCustomProduct(string schkey){
        String searchKey = '%'+schkey+'%';
        List<Custom_Product__c> custProduct = [Select Id, name, Description__c, Price__c, Product_Image_Name__c from Custom_Product__c where name like: searchKey];
        return custProduct;
    }
    
    @AuraEnabled(cacheable=true)
    public static List<Custom_Product__c> getCustomProductAll(){
        List<Custom_Product__c> custProduct = [Select Id, name, Description__c, Price__c, Product_Image_Name__c from Custom_Product__c];
        return custProduct;
    }
}