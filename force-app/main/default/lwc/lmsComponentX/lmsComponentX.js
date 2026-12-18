import { LightningElement, wire } from 'lwc';
import SAMPLEMC from "@salesforce/messageChannel/SampleMessageChannel__c"
import {subscribe, MessageContext, APPLICATION_SCOPE, unsubscribe, publish, releaseMessageContext } from 'lightning/messageService';

export default class LmsComponentX extends LightningElement {
    inputVal
    recievedMessage
    subscription
    @wire(MessageContext)
    context
    
    connectedCallback(){
        this.subscribeMessage()
    }
    
    subscribeMessage(){
        console.log("subscribeMessage method called")
        this.subscription = subscribe(this.context, SAMPLEMC, (message)=>{this.handleMessage(message)}, {scope:APPLICATION_SCOPE})
    }
    
    handleMessage(message){
        console.log("Handle Message method called")
        this.recievedMessage = message.lmsData.value ? message.lmsData.value : 'No Message Published'
        this.subscription = null
    }

    // unsubscribeMessage(){
    //     unsubscribe(this.subscription)
        
    // }

    inputHandler(event){
        this.inputValue = event.target.value
        console.log("Event recieved : "+this.inputValue)   
    }
    publishMessage(){
        const message={
            lmsData:{
                value:this.inputValue,
            }
        }
        console.log("Data ready as Params :"+message)
        publish(this.context, SAMPLEMC, message)
    }
}