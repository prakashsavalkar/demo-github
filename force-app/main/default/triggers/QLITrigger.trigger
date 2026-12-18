trigger QLITrigger on QuoteLineItem (before insert) {
    if(Trigger.isInsert && Trigger.isBefore){
        system.debug('QuoteLineItem New '+Trigger.New);
    }
}