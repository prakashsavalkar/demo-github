trigger AccountTrigger on Account (before insert, before update, before delete, after insert, after update, after delete, after undelete) {
    if (trigger.isInsert)
    {
        if (trigger.isBefore){
            AccountTriggerHandler.doBeforeInsert(trigger.new);
            
        }
    }
        if(trigger.isUpdate && trigger.isAfter)
        {
            system.debug('trigger.new---->'+trigger.new);
            Set<Id> accIdsWhichGotBillingAddressChanged = new Set<Id>();
            for(Account accRec : Trigger.New){
                Account accOldRec = Trigger.OldMap.get(accRec.id);
                if(accRec.BillingStreet != accOldRec.BillingStreet){
                accIdsWhichGotBillingAddressChanged.add(accRec.ID);
                    }
                system.debug('accIdsWhichGotBillingAddressChanged---->'+accIdsWhichGotBillingAddressChanged);
                }
                List<Account> acctsWithContact =[Select id, name,BillingStreet, BillingCity, BillingState, BillingPostalCode, 
                                                    BillingCountry, (Select id from Contacts) from Account 
                                                    WHERE ID in: accIdsWhichGotBillingAddressChanged];
                system.debug('acctsWithContact--->'+acctsWithContact);
                List <Contact> contsToUpdate =new List <Contact>();
                for(Account acc : acctsWithContact){
                    List <Contact> contsOfTheLoopedAccounts = acc.Contacts;
                    System.debug('contsOfTheLoopedAccounts----->'+contsOfTheLoopedAccounts);
                        for(Contact con :contsOfTheLoopedAccounts){
                            con.MailingStreet=acc.BillingStreet;
                            con.MailingCity=acc.BillingCity;
                            con.MailingState=acc.BillingState;
                            con.MailingPostalCode=acc.BillingPostalCode;
                            con.MailingCountry=acc.BillingCountry;
                            contsToUpdate.add(con);
                        }
                    system.debug('contsToUpdate---->'+contsToUpdate);
                }
                if(!contsToUpdate.isEmpty())
                update contsToUpdate;       
        }

    if(trigger.isUpdate){
        if(trigger.isBefore){
            AccountTriggerHandler.doBeforeUpdated(trigger.new, trigger.oldmap);
            AccountTriggerHandler.doBeforeUpdate(trigger.new);
        }
        
        
    }
    if(trigger.isDelete){
        if(trigger.isBefore){
            AccountTriggerHandler.doBeforeDelete(trigger.old);
           
            }
        if(trigger.isAfter){
            AccountTriggerHandler.doAfterDelete(trigger.old);

        }
        }
    if(trigger.isUnDelete){
        if(trigger.isAfter){
            AccountTriggerHandler.doAfterUnDelete(trigger.new);
        }
        }
        
    }