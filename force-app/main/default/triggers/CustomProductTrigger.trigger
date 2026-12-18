trigger CustomProductTrigger on Custom_Product__c (before insert, after insert, before update, after update) {
    CustomProductTrigger__c customSetting = [select id, name, After_Insert__c, Before_Insert__c, After_Update__c, Before_Update__c from CustomProductTrigger__c Limit 1];
    System.Debug('customSetting.After_Insert__c ::::::::> '+customSetting.After_Insert__c);
    System.Debug('customSetting.Before_Insert__c ::::::::> '+customSetting.Before_Insert__c);
    System.Debug('customSetting.After_Update__c ::::::::> '+customSetting.After_Update__c);
    System.Debug('customSetting.Before_Update__c ::::::::> '+customSetting.Before_Update__c);
    
    if(Trigger.isInsert && Trigger.isBefore && customSetting.Before_Insert__c){
        System.debug('Inside Trigger.isInsert && Trigger.isBefore');
    }
    if(Trigger.isInsert && Trigger.isAfter && customSetting.After_Insert__c){
        System.debug('Inside Trigger.isInsert && Trigger.isAfter');
    }
    if(Trigger.isUpdate && Trigger.isBefore && customSetting.Before_Update__c){
        System.debug('Inside Trigger.isUpdate && Trigger.isBefore');
    }
    if(Trigger.isUpdate && Trigger.isAfter && customSetting.After_Update__c){
        System.debug('Inside Trigger.isUpdate && Trigger.isAfter');
    }
}