public with sharing class LeadDupicateEmailPrevention {
    public static void dupicateEmailPrevention(List<Lead> newLeadList) {
        Map<String,Lead> lead_Email_Map = new Map<String, Lead>();
        for(Lead ld : newLeadList){
            if(ld.email != null){
                lead_Email_Map.put(ld.email, ld);
            }
        }
        for(Contact con : [Select email from Contact where email in : lead_Email_Map.keySet()]){
            if(lead_Email_Map.containsKey(con.email)){
                lead_Email_Map.get(con.email).addError('Lead with this email id already exists...!');
            }
        }
        
    }
}