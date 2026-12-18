import { LightningElement, wire } from 'lwc';
import { MessageContext, publish, APPLICATION_SCOPE } from 'lightning/messageService';
import SAMPLEMC from "@salesforce/messageChannel/SampleMessageChannel__c"
export default class Pip_Publisher extends LightningElement {
    
    // msg
    @wire(MessageContext)
    msgContext

    inputHandler(event){
        this.msg = event.target.value;
        console('Message to Publish ==> '+this.msg);
    }
    publishMessage(){
        console.log('this.msg ==> '+this.msg);
        const message={
            lmsData:this.msg,
        };
        console.log('Message to Publish ==> '+message);
        publish(this.msgContext, SAMPLEMC, message);
    }
}