import { LightningElement, track } from 'lwc';

export default class Pip_RenderedCallBackExample extends LightningElement {
    
    
    message = 'Property message..!'
    // hasRendered = true;
    renderedCallback()
    {
        // if(this.hasRendered) {
            console.log('Before RenderedCallback message ==> '+this.message)
            this.message = 'RendercallBacks Message..!'
            console.log('After RenderedCallback message ==> '+this.message)
        // this.hasRendered = false;
        // }
    }
        
    buttonClick(){
        this.message = 'New Message..!'
        console.log('Button clicked message ==> '+this.message)
    }

}