trigger StudentTrigger on Student__c (before insert, before update, after update) {
    
   /* if(Trigger.isInsert && Trigger.isBefore){
        queuesobject stdQueue = [select id, SystemModstamp, SobjectType, QueueId, CreatedById from queuesobject where SobjectType = 'Student__c'];
        for(Student__c std : Trigger.New){
            std.OwnerId = stdQueue.QueueId;
        }
    }*/
    
    /*if(Trigger.isUpdate && Trigger.isBefore){
       set<Id> ownerIds = new set<Id>();
        for(Student__c sss : Trigger.New){
            ownerIds.add(sss.OwnerId);
        }
        system.debug('ownerIds ==> '+ownerIds);
        List<Student__c> std = [select id from student__c where OwnerId =: ownerIds];
        system.debug('No of student records owned by owner ==> '+std.size());
        if(std.size() > 2){
            for(Student__c s1 : Trigger.New){
            s1.addError('You already have 5 student records assigned..!');
        }
        }
    }*/
    
}