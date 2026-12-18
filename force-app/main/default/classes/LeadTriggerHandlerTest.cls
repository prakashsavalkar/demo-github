@isTest
public class LeadTriggerHandlerTest {
    
    @isTest
    private static void LeadAutoConvertTest() {
        // create a Lead
        Lead l1 = new Lead();
        l1.LastName = 'TestLead';
        l1.Company = 'ABC';
        l1.LeadSource = 'Phone Inquiry';
        insert l1;
        Lead myLead = new Lead(LastName = 'Fry', Company='Fry And Sons');              //, LeadSource = 'Phone Inquiry'
        insert myLead;
        LeadStatus convertStatus = [SELECT Id, MasterLabel FROM LeadStatus WHERE IsConverted=true LIMIT 1];
        Database.LeadConvert lc = new Database.LeadConvert();  //Creates a new instance of the Database.LeadConvert class "lc". Contains information used for lead conversion.                
        String opportunityName = mylead.Name;
        lc.setLeadId(myLead.id);    //Sets the ID of the lead to convert. This field is required.
        lc.setSendNotificationEmail(false);
        lc.setOpportunityname(opportunityName); //Sets the name of the opportunity to create. If no name is specified, this value defaults to the company name of the lead.
        lc.setConvertedStatus(convertStatus.MasterLabel); //Sets the lead status value for a converted lead. This field is required.
        Database.LeadConvertResult lcr = Database.convertLead(lc);   // The convertLead(); converts a lead into an account & contact or  an opportunity.                           
        System.assert(lcr.isSuccess());                             // verifies that the lead conversion was successful.
        Account acc = [Select id, name from Account where name = 'Fry And Sons' limit 1];
        system.assertEquals('Fry And Sons', acc.name);
        Opportunity opp = [Select id, name from Opportunity where account.name = 'Fry And Sons' limit 1];
        system.AssertEquals('Fry And Sons Opp Created by Trigger',opp.Name);
        Contact con = [Select id, name from Contact where account.name = 'Fry And Sons' limit 1];
        system.AssertEquals('Fry',con.Name);
    }
    
}