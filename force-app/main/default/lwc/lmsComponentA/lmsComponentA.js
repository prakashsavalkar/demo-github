import { LightningElement, wire } from 'lwc';
import SAMPLEMC from "@salesforce/messageChannel/SampleMessageChannel__c"
import { MessageContext, publish, subscribe, APPLICATION_SCOPE } from 'lightning/messageService';
export default class LmsComponentA extends LightningElement {
    inputValue
    recievedMessage
    subscription
    @wire(MessageContext)
    context                 //we have reference to the all components who are listening to the Message Service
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
        
    }

    unsubscribeMessage(){
        unsubscribe(this.subscription)
        this.subscription = null
    }
    // connectedCallback(){
    //        this.subscribeMessage()    
    // }
    // subscribeMessage(){
    // this.subscript = subscribe(this.context, SAMPLEMC, (message)=>{this.handleMessage(msg)}, {scope:APPLICATION_SCOPE})
    // }
    // handleMessage(message){
    //     console.log(message)
    //     this.recievedMsg = message.lmsData.value? message.lmsData.value:"No Message Recieved"

    // }
}