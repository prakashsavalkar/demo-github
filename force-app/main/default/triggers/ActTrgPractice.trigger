trigger ActTrgPractice on Account (before insert) {
    if(trigger.isInsert){
        system.debug('Inside Insert');
        if(trigger.isBefore){
            system.debug('Inside BeforeInsert');
            for(Account acc:trigger.new){
                if(acc.rating==null){
                    system.debug('Inside if condition');
                    acc.addError('Rating cannot be null');
                }
            }
        }
    }
    /*Adding Description to a Account before insert*/
    if(trigger.isInsert){
        system.debug('Inside Insert');
        if(trigger.isBefore){
            system.debug('Inside BeforeInsert');
            for(Account act:Trigger.new){
                act.Description='Created by demo';
            }
            
        }
    }
}