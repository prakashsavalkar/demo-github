import { LightningElement } from 'lwc';
import pubsub from 'c/pubsub'
/*Component A is going to publish and Component B is going to subscribe */
export default class PubsubComponentA extends LightningElement {
    message                                                //message property
    inputHandler(event){
        this.message = event.target.value                  //message property will store message from input field  
    }
    publishHandler(){                                      // this will get called whenever we wnat to publish some method / message
        pubsub.publish('componentA', this.message)          
    }

    msg
    connectedCallback()         // on loading this componentB it should itself subscribe
    {
        this.callSubscriber()
    }
    //if somebody publish event componentA the message will come in this callBack function & storing this message in message property and render on Component B
    callSubscriber(){
        pubsub.subscribe('componentB', (msg)=>{
            this.msg = msg                              
        })
    }
}