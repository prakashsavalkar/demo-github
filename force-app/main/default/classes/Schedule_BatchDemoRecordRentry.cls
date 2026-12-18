public class Schedule_BatchDemoRecordRentry implements Schedulable{
	
    public void execute(SchedulableContext sc){
        Id batchId = Database.executeBatch(new BatchDemoRecordRentry(),200);
        system.debug('batchId >>>>>>> '+batchId);
    }
}