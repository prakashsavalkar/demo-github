public class LeadTriggerHandler {
    public static void doAfterInsert(List<Lead> newLeadList)
    {
    //LeadAutoConvert(newLeadList);
    LeadCreateAccountContact(newLeadList);
	System.debug('Inside Trigger Handler...!');                             
    }
    
    public static void doAfterUpdate(List<Lead> newLeadList){
    	LeadAutoConvert(newLeadList);
    }
    public static void doAfterUpdate(List<Lead> newLeadList, Map<Id, Lead> leadOldMap){
        Set<Id> leadIds = new Set<Id>();
        for(Lead ld : newLeadList){
            if(ld.Company != leadOldMap.get(ld.Id).Company){
                leadIds.add(ld.Id);
            }
        }
        system.enqueueJob(new leadQueueable(leadIds));
    }
	
    public static void LeadCreateAccountContact(List<Lead> newLeadList)
    {
        System.debug('Inside Trigger Handler Method To create Account...!');
        List<Account> accList = new List<Account>();
        for(Lead ld : newLeadList){
            Account a = new Account();
            a.Name = ld.Company;
            accList.add(a);
        }
        if(!accList.isEmpty()){
            try{
                insert accList;
                system.debug('accList ========> '+accList);
                system.debug('accList Id ========> '+accList[0].id);
                createContact(accList[0].id, newLeadList);
            }
            catch(DMLException ex){
                System.debug('Error Creating Account Record ===> '+ex.getMessage());
            }
        }
        	
    }
    
    public static void createContact(Id accId, List<Lead> ldList){
        System.debug('Inside Trigger Handler Method To create Contact...!');
        List<Contact> conList = new List<Contact>();
        for(Lead ld : ldList){
           	Contact con = new Contact();
            con.LastName = ld.LastName;
            con.LastName = ld.FirstName;
            con.AccountId = accId;
            conList.add(con);
        }
        if(!conList.isEmpty()){
            try{
                insert conList;
                system.debug('conList ========> '+conList);
            }
            catch(DMLException ex){
                System.debug('Error Creating Account Record ===> '+ex.getMessage());
            }
        }
        	
    }
    public static void LeadAutoConvert(List<Lead> newLeadList)
    {
        List<Database.LeadConvert> leadList = new List<Database.LeadConvert>();
	LeadStatus ls = [Select MasterLabel from LeadStatus where isConverted = true limit 1];
	for(Lead ld : newLeadList){
		if(!ld.isConverted && ld.Total_Lead_Score__c > 15){
		Database.LeadConvert ldConvert = new Database.LeadConvert();
		ldConvert.setLeadId(ld.Id);
		ldConvert.setConvertedStatus(ls.MasterLabel);
		leadList.add(ldConvert);
		}
	}
	if(!leadList.isEmpty()){
		Database.convertLead(leadList);
	}
        
        
        
   /* LeadStatus convertStatus = [Select MasterLabel from LeadStatus where IsConverted = true limit 1];
		List<Database.LeadConvert> leadConverts = new List<Database.LeadConvert>(); //List to store LeadAutoConvert fields
            for (Lead lead: newLeadList) 
            {
            if (!lead.isConverted && lead.LeadSource == 'Phone Inquiry') 
                {
                    Database.LeadConvert lc = new Database.LeadConvert(); //lc instance will set the information required for conversion
                    String opportunityName = lead.Name;
                    lc.setLeadId(lead.Id);            //lc.setAccountId(AccountId); // you can set the AccountId instead of create a new account and contact is created the mention account
                    lc.setSendNotificationEmail(false);
                    lc.setOpportunityName(opportunityName);   //lc.setDoNotCreateOpportunity(true); // Optional to create a Opportunity
                    lc.setConvertedStatus(convertStatus.MasterLabel);
                    leadConverts.add(lc);
                }
            }
            if (!leadConverts.isEmpty())
                {
                    List<Database.LeadConvertResult> lcr = Database.convertLead(leadConverts); //convertLead() method to convert a lead into acc, con & Opp	
                    
        }*/

    }
    
}