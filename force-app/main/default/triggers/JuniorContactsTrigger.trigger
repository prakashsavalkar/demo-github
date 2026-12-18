trigger JuniorContactsTrigger on JuniorContacts__c (after insert) {
    if(Trigger.isAfter && Trigger.isInsert){
        JuniorContactsTriggerHandler.doAfterInsert(Trigger.New);
    }
}