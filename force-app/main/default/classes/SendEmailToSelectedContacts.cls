global class SendEmailToSelectedContacts implements Database.Batchable<sObject>{
    public Id[] recordId;
   
    global SendEmailToSelectedContacts(Id[] recordId) {
        this.recordId = recordId;
    }
    global SendEmailToSelectedContacts() {
        
    }
   	global Database.QueryLocator start(Database.BatchableContext BC){
        	system.debug('Inside Batch Apex Start Method...!');
            return Database.getQueryLocator([SELECT Id, Email, FirstName, LastName FROM Contact WHERE Id IN :recordId]);
   }

   global void execute(Database.BatchableContext BC, List<Contact> contacts){
        system.debug('Inside Batch Apex Execute Method...!');
      	List<Messaging.SingleEmailMessage> messages = new List<Messaging.SingleEmailMessage>();
        for (Contact contact : contacts) {
        	Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
            message.setTargetObjectId(contact.Id);
            message.setSaveAsActivity(false);
            message.setSenderDisplayName('Your Name');
            message.setUseSignature(false);
            message.setBccSender(false);
            message.setToAddresses(new List<String>{contact.Email});
            message.setSubject('Welcome ' + contact.FirstName + '!');
            messages.add(message);
        }
       		List<Messaging.SendEmailResult> results = Messaging.sendEmail(messages);
         	for (Messaging.SendEmailResult result : results) {
            if (!result.isSuccess()) {
                System.debug('Error sending email: ' + result.getErrors()[0].getMessage());
            }
        }
   }

   global void finish(Database.BatchableContext BC){
			system.debug('Inside Batch Apex Finish Method...!');
   }
}