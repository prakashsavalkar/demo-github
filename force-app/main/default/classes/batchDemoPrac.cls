global class batchDemoPrac implements Database.Batchable <Sobject>, Database.Stateful {
    global Map<Id, String> sucErrMap;
    global Database.QueryLocator start(Database.BatchableContext bc){
        String dat = '%BatchBatch';
        String srh = '\''+dat+'\'';             
        String query = 'select id, Lastname from Contact where lastname like :';
        String finalQuery = query + srh;
        System.debug('finalQuery ====> '+finalQuery);
        return database.getQueryLocator(finalQuery);
    }
    
    global void execute(Database.BatchableContext bc, List<Contact> accList){
        System.debug('Size of accList ===> '+accList.size());
        sucErrMap = new Map<Id, String>();
        List<contact> accUpdate = new List<contact>();
        String rem = 'BatchBatch';
        for(contact acc : accList){
            acc.LastName = acc.LastName.remove(rem);
            accUpdate.add(acc);
        }
        system.debug('accList ====> '+accList);
        system.debug('accUpdate ====> '+accUpdate);
        if(!accUpdate.isEMpty()){
            Database.Saveresult[] results = Database.update(accUpdate, false);
            for(Database.Saveresult srs : results){
                if(srs.isSuccess()){
                    sucErrMap.put(srs.getId(), 'Success');
                    system.debug('srs.getId() Success ========> '+srs.getId());
                }
                else{
                    for(Database.Error err : srs.getErrors()){
                        sucErrMap.put(srs.getId(), err.getMessage());
                        system.debug('srs.getId() error ========> '+srs.getId());
                    }    
                }
                
            }
            system.debug('sucErrMap ====> '+sucErrMap);
        }
    }
    
    global void finish(Database.BatchableContext bc){
        system.debug('sucErrMap ====> '+sucErrMap);       
    }
}