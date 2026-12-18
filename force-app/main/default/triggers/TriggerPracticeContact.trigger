trigger TriggerPracticeContact on Contact (before insert, after insert, after delete, after update, after undelete) {
    if(Trigger.isAfter && Trigger.isInsert){
        TriggerPracticeContactHandler.doAfterInsert(Trigger.New);
    }
    if(Trigger.isAfter && Trigger.isDelete){
        TriggerPracticeContactHandler.doAfterDelete(Trigger.Old);
    }
    if(Trigger.isAfter && Trigger.isUpdate){
        TriggerPracticeContactHandler.doAfterUpdate(Trigger.New);
    }
    if(Trigger.isAfter && Trigger.isUndelete){
        TriggerPracticeContactHandler.doAfterUndelete(Trigger.New);
    }
}