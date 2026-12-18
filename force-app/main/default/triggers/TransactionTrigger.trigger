trigger TransactionTrigger on Transaction__c (after insert) {
	if(Trigger.isInsert && Trigger.isAfter){
		TransactionHandler.doAfterInsert(Trigger.new);
	}
}