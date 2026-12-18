import { LightningElement, api } from 'lwc';
import NAME from '@salesforce/schema/Contact.Name';
import Email from '@salesforce/schema/Contact.Email';

export default class Pip_LREF_Update_Contact extends LightningElement {

    @api objectApiName;
    @api recordId;
    name = NAME;
    email = Email;
}