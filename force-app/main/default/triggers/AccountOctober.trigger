trigger AccountOctober on Account (before update, after update) {
    if(Trigger.isUpdate && Trigger.isBefore){
        AccountOctoberHandler.doBeforeUpdate(Trigger.new, Trigger.OldMap);
       // AccountOctoberHandler.doBeforeUpdate(Trigger.new, null);
    }
    
    if(Trigger.isUpdate && Trigger.isAfter){
     AccountOctoberHandler.doAfterUpdate(Trigger.new, Trigger.OldMap);
       
      
    }
}