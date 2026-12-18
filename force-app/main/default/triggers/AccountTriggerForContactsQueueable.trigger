trigger AccountTriggerForContactsQueueable on Account (after insert) {
    if(Trigger.isAfter && Trigger.isInsert){
        System.enqueueJob(new ContactCreationQueueable(Trigger.New)); // Tigger.new is the list accounts which will sent as parameter to the Queueable instance. 
    }                                                                   // This will invoke the Queueable class                             
}