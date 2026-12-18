public class sobjetDemoTavant {
    public static void sobjectTrial(){
        Set<Id> mixedIds = new Set<Id>{'0012w00000zhYWXAA2','0012w00000LzeJvAAJ','0032w00001QBbCXAA1','0032w00000muMh0AAE'}; //,'0062w00000FXmFVAA1','0062w00000BshddAAB'
            system.debug('mixedIds ===> '+mixedIds);
        Map<Schema.sObjectType, Set<Id>> mapSobject = new Map<Schema.sObjectType, Set<Id>>();
        
        for(Id ids : mixedIds){
            if(!mapSobject.containsKey(ids.getsobjecttype())){
                mapSobject.put(ids.getsobjecttype(), new Set<Id>{ids});    
            }
            else{
                mapSobject.get(ids.getsobjecttype()).add(ids);
            }
        }
        system.debug('mapSobject ===> '+mapSobject);
        //mapSobject ===> {Account={0012w00000LzeJvAAJ, 0012w00000zhYWXAA2}, Contact={0032w00000muMh0AAE, 0032w00001QBbCXAA1}, Opportunity={0062w00000BshddAAB, 0062w00000FXmFVAA1}}
    
    for(sObjectType str : mapSobject.keySet()){
        system.debug('str === '+str);
        system.debug('mapSobject.get(str) === '+mapSobject.get(str));
        String objName = String.valueOf(str);
        Set<Id> setIds = mapSobject.get(str);
        system.debug('objName === '+objName);
        system.debug('setIds === '+setIds);
        List<sobject> sobj = Database.Query('Select Id, Description from '+String.valueOf(str)+ 'where Id in : '+mapSobject.get(str)); 
        System.debug('sobj query result ::::::::> '+sobj);
        /*for(sobject obj : sobj){
            	obj.Description = 'This is the Description from Sobject Functionality..!';
		}*/
    }
}
}