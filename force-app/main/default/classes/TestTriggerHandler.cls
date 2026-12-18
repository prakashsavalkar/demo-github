public class TestTriggerHandler {
    public static void doAfterInsert(List<Test__c> newList){
        assignPermissionSet(newList);
    }
    
    public static void doAfterDelete(List<Test__c> oldList){
        removePermissionSet(oldList);
    }
    
    public static void removePermissionSet(List<Test__c> oldList){
        Set<Id> UserIds = new Set<Id>();
        String UserType;
        
		for(Test__c tt : oldList){
            if(tt.User_Type__c == 'Approver' && tt.User_Type__c != null){
                UserIds.add(tt.User_Name__c);
                UserType = '%'+tt.User_Type__c +'%';
            }
            else{
                UserIds.add(tt.User_Name__c);
                UserType = '%'+tt.User_Type__c +'%';
            }
        }
        List<PermissionSetAssignment> psa = [select PermissionSetId, AssigneeId, PermissionSet.Name 
                                             from PermissionSetAssignment 
                                             where AssigneeId in : UserIds 
                                             and (PermissionSet.Name like '%Approver%' OR PermissionSet.Name like '%Publish%')];
        if(!psa.isEmpty()){
            delete psa;
        }
        
        
        
    }
    
    public static void assignPermissionSet(List<Test__c> newList){
        System.debug('newList ==> '+newList); 
        Set<Id> UserIds = new Set<Id>();
        Map<Id, Test__c> userIdAndType = new Map<Id, Test__c>();
        String UserType;
        String groupName;
        for(Test__c tt : newList){
            if(!userIdAndType.containsKey(tt.User_Name__c)){
                userIdAndType.put(tt.User_Name__c, tt);
            }
            if(tt.User_Type__c == 'Approver' && tt.User_Type__c != null){
                UserIds.add(tt.User_Name__c);
                UserType = '%'+tt.User_Type__c +'%';
                groupName = tt.Assigne_To__c;
            }
            else{
                UserIds.add(tt.User_Name__c);
                UserType = '%'+tt.User_Type__c +'%';
                groupName = tt.Assigne_To__c;
            }
        }
        System.debug('userIdAndType ======> '+userIdAndType);
        System.debug('UserIds ==> '+UserIds);
        List<PermissionSet> permissionSetIds = [Select id, name from PermissionSet where name Like : UserType];
        system.debug('permissionSetIds ==> '+permissionSetIds);
        Map<Id, PermissionSet> mapPermissionSetIds = new Map<Id, PermissionSet>([Select id, name from PermissionSet where name Like '%Approver%' or name like '%Publish%']);
        system.debug('Map<Id, PermissionSet> mapPermissionSetIds ==> '+mapPermissionSetIds);
        List<PermissionSetAssignment> permissionSetList = new List<PermissionSetAssignment>();
        Map<Id, PermissionSetAssignment> mapPermissionSetList = new Map<Id, PermissionSetAssignment>();
     /*   for(Id userId : userIdAndType.keySet()){
            PermissionSetAssignment psa1 = new PermissionSetAssignment();
            psa1.PermissionSetId = mapPermissionSetIds.get(); 
            psa1.AssigneeId = userId;
        }*/
        
        for(Test__c tt : newList)
        {   
            for(PermissionSet ps : permissionSetIds){
                PermissionSetAssignment psa = new PermissionSetAssignment();
                psa.PermissionSetId = ps.Id; 
                psa.AssigneeId = tt.User_Name__c;
                permissionSetList.add(psa);
            }
            
        }
        system.debug('permissionSetList ==> '+permissionSetList);
        String futureRec = json.Serialize(permissionSetList);
        TestTriggerFuture.method(futureRec);
        
        List<Group> grp = [Select id, name from Group where name like : groupName];
        List<GroupMember> gmList = new List<GroupMember>();
        for(Test__c tm : newList){
            GroupMember gm = new GroupMember();
        	gm.GroupId = grp[0].Id;
        gm.UserOrGroupId = tm.Id;    
        }
        
            
    }
   
}