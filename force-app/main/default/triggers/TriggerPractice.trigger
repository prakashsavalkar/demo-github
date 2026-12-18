trigger TriggerPractice on Opportunity (after insert, after delete, after update, after undelete) {
    if(Trigger.IsInsert && Trigger.IsAfter){
        TriggerPracticeOppHandler.doAfterInsert(Trigger.new);
    }
    if(Trigger.Isdelete && Trigger.IsAfter){
        TriggerPracticeOppHandler.doAfterDelete(Trigger.old);
    }
    if(Trigger.Isupdate && Trigger.IsAfter){
        TriggerPracticeOppHandler.doAfterUpdate(Trigger.new);
    }
    if(Trigger.IsUndelete && Trigger.IsAfter){
        TriggerPracticeOppHandler.doAfterUndelete(Trigger.new);
    }
}