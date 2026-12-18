trigger Demo on Account (after insert) {
    /*if(Trigger.isAfter && Trigger.isInsert){
        List<Messaging.SingleEmailMessage> mailList =  new List<Messaging.SingleEmailMessage>();
        List<user> usr = [select id, name, profileId, profile.name, email from user where profile.name = 'System Administrator'];
        for(Account acc : Trigger.new){
            Messaging.SingleEmailMessage newMail = new Messaging.SingleEmailMessage();
            String[] sendTo = new String[]{usr[0].email};
            newMail.setToAddresses(sendTo);
            newMail.setSubject('Account as been Created..!');
            String body = 'Hello ' + usr[0].name + ', '; 
            body += 'An account has been created and the name is '+acc.Name+'.';     
            newMail.setHtmlBody(body);
            mailList.add(newMail);
        }
        Messaging.sendEmail(mailList);
    }*/
}