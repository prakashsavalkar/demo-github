import { LightningElement } from 'lwc';
import NAME from '@salesforce/schema/Contact.Name'
import CONTACT_OBJ from '@salesforce/schema/Contact'
import { ShowToastEvent } from 'lightning/platformShowToastEvent'

export default class Pip_LREF_AppPAge extends LightningElement {

    objectApiName = CONTACT_OBJ;
    fieldName = NAME;
    successHandler(event){
        const msg = new ShowToastEvent({
            message:'Contact Created Successfully',
            title:'success',
            variant:'success'
        })
        this.dispatchEvent(msg)
    }
}