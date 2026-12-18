import { LightningElement } from 'lwc';
import CONTACT_OBJ from '@salesforce/schema/Contact'
import FIRST_NAME from '@salesforce/schema/Contact.FirstName'
import LAST_NAME from '@salesforce/schema/Contact.LastName'
import EMAIL from '@salesforce/schema/Contact.Email'
import { ShowToastEvent } from 'lightning/platformShowToastEvent'

export default class Pip_RecordEditForm extends LightningElement {

    objectApiName = CONTACT_OBJ;
    firstName = FIRST_NAME;
    lastname = LAST_NAME;
    email = EMAIL;
    contactId;
    handleSuccess(event){
        this.contactId = event.detail.id;
        console.log('this.contactId ==> '+this.contactId);
        const toastMsg = new ShowToastEvent({
            title:'Success',
            message:'Contact Created Successfully..!',
            variant:'Success'
        });
        this.dispatchEvent(toastMsg);
        
    }
}