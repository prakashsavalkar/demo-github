public class Demo_LWC_Practicse {
    @Auraenabled
    public static List<Contact> getContacts(Id accId){
        List<Contact> conList = [Select Id, LastName from Contact where AccountId =: accId];
        if(!conList.isEmpty()){
        	return conList;    
        }	
        else{
            return null;
        }    
    }
    @Auraenabled(cacheable=true)
    public static List<Contact> getWiredContacts(){
        List<Contact> conList = [Select Id, LastName from Contact Limit 5];
        if(!conList.isEmpty()){
        	return conList;    
        }	
        else{
            return null;
        }    
    }
    public static void createQuoteandOLI(){
        List<Opportunity> oppList = [Select Id, AccountId from opportunity where AccountId != null Limit 1];
        system.debug('oppList ::::::::::> '+oppList);
        Quote qc = new Quote();
        qc.Name = 'Demo Quote 28/05/2024';
        qc.OpportunityId = oppList[0].Id;
        system.debug('Quote Created ::::> '+qc);
        Insert qc;
    }
}