import { LightningElement, api } from 'lwc';
import NAME from '@salesforce/schema/Contact.Name'
import {ShowToastEvent} from 'lightning/platformShowToastEvent'

export default class Pip_LRVF_Pract extends LightningElement {

    @api objectApiName;
    @api recordId

    nameField = NAME;
    successHandler(event){
        const msg = new ShowToastEvent({
            title:'Success',
            message:'Updated Successfully..!',
            variant:'Success'
        })
        this.dispatchEvent(msg);
    }
}