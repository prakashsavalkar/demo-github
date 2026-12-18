import { LightningElement, api, wire} from 'lwc';
import getContact from '@salesforce/apex/PipController.getContact'

 

export default class PipChildapiExample extends LightningElement {

    @api message
    @api recordId
    
    
    msg(event){
        const toPass = event.target.value;
        const cuEvent = new CustomEvent('mycuevent',{
            detail : toPass
        })
        this.dispatchEvent(cuEvent)
    }

    @wire(getContact,{rec:"$recordId"})
    wiredContact
}