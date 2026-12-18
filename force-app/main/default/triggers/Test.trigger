trigger Test on Test__c (after insert, after delete) {
    if(Trigger.isInsert && Trigger.isAfter){
        TestTriggerHandler.doAfterInsert(Trigger.New);
    }
    
    if(Trigger.isDelete && Trigger.isAfter){
        TestTriggerHandler.doAfterDelete(Trigger.Old);
    }
}