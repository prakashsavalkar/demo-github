public class HandsOn {
    public static void practice(String ain){
        List<Account> accList = [select id, name from account where Id =: ain];
        List<Opportunity> oppList = [select id, name, amount, stagename, accountId from opportunity where accountId =: ain];
        decimal counter = 0;
        for(Opportunity opp : oppList){
            counter++;
            system.debug('Opportunity Record No : '+counter);
            system.debug('Opp Record Id : '+opp.Id);
            system.debug('Name : '+opp.name);
            system.debug('Amount : '+opp.amount);
            system.debug('StageName : '+opp.stagename);
            system.debug('Opp Parent Record Id : '+opp.accountId);
            system.debug('<<<<<<<<<<<< >>>>>>>>>>>>> ');
        }
    }
}