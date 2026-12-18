import { LightningElement, wire } from 'lwc';
import { MessageContext, subscribe, unsubscribe } from 'lightning/messageService';
import SAMPLEMC from "@salesforce/messageChannel/SampleMessageChannel__c"

export default class Pip_Subscribe extends LightningElement {
    subscription = null;
    messageRecieved

    @wire(MessageContext)
    mContext;
    
    connectedCallback(){
        this.subscribeToMessageChannel();
        console.log('1. Inside ConnectedCallBack')
    }

    disconnectedCallback() {
        unsubscribe(this.subscription);
        this.subscription = null;
    }
    
    handleSubscribe(){
        this.subscribeToMessageChannel();
    }

    subscribeToMessageChannel(){
        if(!this.subscription){
            this.subscription = subscribe(
                this.mContext, 
                SAMPLEMC, 
                (message )=> {this.handleMessage(message)}
                );
        }
    }

    handleMessage(message){
        this.messageRecieved = message.lmsData;
    }
    unsubscribeHandle(){
        unsubscribe(this.subscription);
        this.subscription = null;
    }
}