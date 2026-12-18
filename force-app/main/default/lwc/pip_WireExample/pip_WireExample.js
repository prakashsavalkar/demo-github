import { LightningElement, wire} from 'lwc';
import getContacts from '@salesforce/apex/PipController.getContacts'

const COLUMNS = [
    {label:'First Name', fieldName:'FirstName', type:'text'},
    {label:'Last Name', fieldName:'LastName', type:'text'},
    {label:'Email', fieldName:'Email', type:'text'}
];

export default class Pip_WireExample extends LightningElement {

    isSpinner = false;
    contactList
    column = COLUMNS;

    connectedCallback(){
            this.isSpinner = true;
            console.log('Inside ConnectedCallBack')
    }

    @wire(getContacts)
    wireContacts({data,error}){
        this.isSpinner = false;
        console.log('Inside Wire method')
        if(data){
            this.contactList = data;
            console.log('this.contactList ==> '+JSON.stringify(this.contactList));
        }
        else if(error){
            this.error = error;
        }
        this.isSpinner = false;
    }
}