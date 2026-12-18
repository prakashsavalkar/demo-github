public class batchDeno implements Database.Batchable<sObject>{
    public database.QueryLocator start(database.BatchableContext bc){
        string query = 'select id, lastname, email from Contact';
        query += 'where lastname Like %Demo 2%';
        system.debug('query >>>>>>>>>>>>>>>>> '+query);
        return database.getQueryLocator(query);
    }
    public void execute(Database.BatchableContext bc, List<Contact> conList){
        List<Messaging.SingleEmailMessage> msgList = new List<Messaging.SingleEmailMessage>();
        for(Contact con:conList){
            Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
            String[] email = new String[]{con.email};
            message.setToAddresses(email);
            message.setPlainTextBody('Hi,,,,,');
            message.setSubject('Mail from Salesforce Org');
            Messaging.SingleEmailMessage[] messages = new Messaging.SingleEmailMessage[]{message};
        	Messaging.SendEmailResult[] result = Messaging.sendEmail(messages);
            if(result[0].success){
                System.debug('Email sent successfully..!');
            }
            else{
                System.debug('Email sending failied '+  result[0].errors[0].message);
            }
        }
        
    }
    public void finish(database.BatchableContext bc){
        
    }
}