trigger RecurssionDemoTrigger on Contact (after update) {
    if(trigger.isAfter && trigger.isUpdate){
        Set<Id> conIds = new Set<Id>();
        if(!preventRecursion.firstCall){
            preventRecursion.firstCall = true;
            for(Contact con : Trigger.New){
                {
                    conIds.add(con.Id);
                }
            }
            }
            List<Contact> conup = new List<Contact>();
            for(Contact conlist : [Select id, Description from Contact where id in: conIds]){
                conlist.Description = 'Updated';
                conup.add(conlist);
            }
            if(!conup.isEmpty()){
                update conup;
            }
    }
}    
    
    
    
    /*Map<String, Set<Id>> preventRecurrsionMap = new Map<String, Set<Id>>();
if(!preventRecurrsionMap.containskey('afterUpdate')){
preventRecurrsionMap.put('afterInsert', new Set<Id>());
}
for(Contact con : Trigger.new){
if(!preventRecurrsionMap.get('afterUpdate').contains(con.Id)){
conIds.add(con.Id);
preventRecurrsionMap.get('afterUpdate').add(con.id);
}
}*/