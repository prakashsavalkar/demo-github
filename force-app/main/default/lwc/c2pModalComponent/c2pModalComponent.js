import { LightningElement } from 'lwc';

export default class C2pModalComponent extends LightningElement {

    closeHandler(){
        const myEvent = new CustomEvent('close',{           //Created custom event to close modal
            // detail: "Modal Closed Successfully"         //data
            detail:  {
                msg:"Modal Closed Successfully"            //data in the form of object      
            }                                  
        })    
        this.dispatchEvent(myEvent)                 //Dispatched this event so that someone can listen
    }
}