public class AccountTriggerHandler {
    public static void doBeforeInsert(List<Account> newAccList)
    {
        		verifyAddress(newAccList);
        		annualRevenueError(newAccList);
        		defaultField(newAccList);
    }
    Public static void doAfterInsert(List<Account> newAccList)
    {
        		createContact(newAccList);
    }
    
    Public static void doBeforeUpdate(List<Account> newAccList)
      {
                defaultField(newAccList);
          		calOpportunityAmount(newAccList);
                CountAccountOpportunity(newAccList);
          		 
    }
    public static void doBeforeUpdated(List<Account> newAccList, Map<Id,Account> OldAccList)
    {
        accountUpdateError(newAccList, OldAccList);
    }
    public static void doBeforeDelete(List<Account> newAccList)
    {
        		accountDelete(newAccList);
    }
    public static void doAfterDelete(List<Account> oldListAccount){
        deleteAccountNotificationEmail(oldListAccount);
    }
    public static void doAfterUnDelete(List<Account> newAccList)
    {
        unDeleteAccountNotificationEmail(newAccList);
    }
/* While user creating an account, If user provides Billing address but not Shipping address, */
/* Write a logic to populate Shipping address with Billing Address */     
/* What Operation	: Insert */
/* Which Event		: Before */
    public static void verifyAddress(List<Account> newAccList)
        {
            for(Account obj:newAccList)
            {
            obj.ShippingStreet=obj.BillingStreet;
            obj.ShippingCity=obj.BillingCity;
            obj.ShippingState=obj.BillingState;
            obj.ShippingPostalCode=obj.BillingPostalCode;
            obj.ShippingCountry=obj.BillingCountry;
            }
   		}
/*When a user create or update accounts then rating should be 'Hot' and give an error if the Account Number is Null*/
/* What Operation	: Insert & Update */
/* Which Event		: Before */
    public static void defaultField(List<Account> newAccList)
    {
            for(Account obj:newAccList){
            obj.rating='Hot';
            if(obj.AccountNumber==null){
                obj.addError('Account number cannot be null');
            }
        }
    }
/* An active account should not be deleted. */
/* What Operation	: Delete */
/* Which Event		: Before */    
    public static void accountDelete(List<Account> newAccList){
               for(Account acc : newAccList){
            if(acc.Active__c == 'yes'){
                acc.addError('Active account cannot be deleted..!');
            }   
        }
    }
    //When an account is updated, update the total sum on all its child opportunities on account
    public static void calOpportunityAmount(List<Account> accList){      //list of account which were updated
        Set<Id> accidSet = new Set<Id>();				//this Set contains AccountId for all the accounts from List accList
        for(Account ac:accList){
            accidSet.add(ac.id);
        }									//below SOQL will query the account and opportunity amounts records from Set accidSet
        List<Account> allAccountWithOpportunity = [select id, name, Total_Opportunity_Amount__c, (select id, Amount from Opportunities) from Account where ID in:accidSet];
        Decimal total = 0;
        Map<Id, Decimal> mapOfAccountWithTotalSum = new Map<Id, Decimal>();   //this Map will store the mapping of AccountId & totla
        for(Account obj:allAccountWithOpportunity){
            for(Opportunity op:obj.Opportunities){
                total = total + op.Amount;
            }
            mapOfAccountWithTotalSum.put(obj.id, total);
        }
        for(Account ac1:accList){
            ac1.Total_Opportunity_Amount__c=mapOfAccountWithTotalSum.get(ac1.id);
        }
    }
    
    public static void CountAccountOpportunity(List<Account> accList){
        Set<Id> accidSet = new Set<Id>();
        for(Account ac:accList){
            accidSet.add(ac.id);
        }
        List<Account> countOpportunity =[select id, name, Total_Opportunities__c, (select id, name from Opportunities)from Account where ID in:accidSet];
            for(Account obj:CountOpportunity){
                List<String> count = new List<String>();
            for(Opportunity op:obj.Opportunities){
                                count.add(obj.name);
            }
                 count.size();
    }

        }
/* When a user is creating an account, Write a business logic to give an error if the Annual revenue>1000. */
/* What Operation	: Insert */
/* Which Event		: Before */
    public static void annualRevenueError(List<Account> newAccList)
    {
        for(Account acc : newAccList)
        {
            if(acc.AnnualRevenue<1000)
                acc.adderror('Annual Revenue is less than 1000..!');
        }
    }
/* When a user is creating an account, Write a business logic to create a contact record for same account. */
/* What Operation	: Insert */
/* Which Event		: Before */
    public static void createContact(List<Account> newAccList)
    {
        List <Contact> createContact = new List <Contact>();
        for(Account acc : newAccList)
        {
            Contact con = new Contact();
            con.AccountId = acc.Id;
            con.lastName = acc.name;
            createContact.add(con);
            system.debug('Inside for loop'+con);
        }
        if(createContact.size()>0)
           insert createContact;
        
 		system.debug('DML performed'+createContact);   
    }
/* When user updates account record, If user chnages the account name 
   throw an Error "Account name once created cannot be modified". */
/* What Operation	: Update */
/* Which Event		: Before */
	public static void accountUpdateError(List <Account> newAccList, Map<Id,Account> OldAccList)
    {
       for(Account accNew : newAccList)
        {
            Account accOld = OldAccList.get(accNew.Id);
            if(accNew.Name!=accOld.Name)
            {
            system.debug('Old Account Name--->'+accOld.Name);
            system.debug('New Account Name--->'+accNew.Name);
            accNew.addError('Account name once created cannot be modified');
            }
        }
    }
/* When user deletes an account then send an email notification to the User. */
/* What Operation	: Delete */
/* Which Event		: After */
    public static void deleteAccountNotificationEmail(List<Account> oldListAccount){
        List<Messaging.SingleEmailMessage> emailObjs = new List<Messaging.SingleEmailMessage>();
            for(Account accOld : oldListAccount){
        	Messaging.SingleEmailMessage emailObj = new Messaging.SingleEmailMessage();
            List<String> emailAddress = new List<String>();
            emailAddress.add(UserInfo.getUserEmail());
            emailObj.settoaddresses(emailAddress);
            emailObj.setSubject('Account "'+accOld.name+'" has been successfully deleted.');
            emailObj.setPlainTextBody('This to notify that the account "'+accOld.name+'" has been deleted sucessfully..!');
            emailObjs.add(emailObj);
            
       }
        Messaging.sendEmail(emailObjs);
   }
/* When user Undeletes an account then send an email notification to the User. */
/* What Operation	: UnDelete */
/* Which Event		: After	   */
//Email Class whose namespace is "Messaging" provides classes and methods for Salesforce outbound and inbound email functionality.
//Usage SingleEmailMessage extends Email and inherits all of its methods.
//SingleEmailMessage Methods Contains methods for sending single email messages.
//Messaging.sendEmail sends a message to one or more recipients, routing the message over whatever networks are necessary.
    public static void unDeleteAccountNotificationEmail(List<Account> newAccList){
        List<Messaging.SingleEmailMessage> emailObjs = new List<Messaging.SingleEmailMessage>();
        	for(Account accNew : newAccList){
                Messaging.SingleEmailMessage emailObj = new Messaging.SingleEmailMessage();
                List<String> emailAddress = new List<String>();
                emailAddress.add(UserInfo.getUserEmail());
                emailObj.setToAddresses(emailAddress);
                emailObj.setSubject('Account "'+accNew.name+'" has been sucessfully restored.');
                emailObj.setPlainTextBody('This is to confirm that the account "'+accNew.name+'" has been restored.');
                emailObjs.add(emailObj);
        	}
       	 		Messaging.sendEmail(emailObjs);
    }
}

/*-******BEST PRACTICES WHILE WRITING APEX  TRIGGERS******************-
1. One Trigger per object. (Becoz order of execution is not gauranted in multiple triggers written on Same object)
2. Bulkify your Trigger. Means the code should work if records are inserted/deleted/updated/undeleted in bulk.
3. Avoid DMl Statements & SQl Queries in For() Loop.
4. Do not write Logics in Trigger, Use Trigger Handler instead.
5. Avoid hardcoding Ids.
6. Prevent recursive Triggers.
7. Use comments to make your Trigger readable. */