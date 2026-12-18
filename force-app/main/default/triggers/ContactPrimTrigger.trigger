trigger ContactPrimTrigger on Contact (after insert, after update, after delete, before insert) {
    if(Trigger.IsInsert && Trigger.IsBefore)
        {
            ContactPrimTriggerHandler.doBeforeInsert(Trigger.New);
            
        }
    if(Trigger.IsInsert && Trigger.IsAfter)
        {
           // ContactPrimTriggerHandler.doAfterInsert(Trigger.New);
            ContactPrimTriggerHandler.doAfterInsert(Trigger.New);
        }
    if(Trigger.isUpdate && Trigger.IsAfter)
        {
          //  ContactPrimTriggerHandler.doAfterUpdate(Trigger.New);
        }
    
    if(Trigger.Isdelete && Trigger.IsAfter)
        {
         //   ContactPrimTriggerHandler.makecontactPrimaryAfterDelete(Trigger.old);
        //    system.debug('Trigger.New ==> '+Trigger.old);
        }
}