public class MixDMLdemoclass {
	
    public static void insertUser(){
        
        Application__c app = new Application__c();
        app.name = 'Teams';
        app.Status__c = 'Applied';
        insert app;
    
        User newUser = new User();
        newUser.FirstName = 'kishore';
        newUser.LastName = 'Nagpure';
        newUser.Email = 'kishore.Nagpure@example.com';
        newUser.Username = 'Nagpure.kishore@example.com';
        newUser.Alias = 'NK';
        newUser.CommunityNickname = 'kishoresdjgfsdgf';
        newUser.TimeZoneSidKey = 'GMT';
        newUser.LocaleSidKey = 'en_US';
        newUser.EmailEncodingKey = 'UTF-8';
        newUser.ProfileId = '00e2w000002n7IoAAI'; // Replace with the actual Profile Id
        newUser.LanguageLocaleKey = 'en_US';
        insert newUser;
    }
}