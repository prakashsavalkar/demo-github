import { LightningElement } from 'lwc';
import ACCOUNT_OBJ from '@salesforce/schema/Account'
import NAME from '@salesforce/schema/Account.Name'
import ANNUALREVENUE from '@salesforce/schema/Account.AnnualRevenue'
import RATING from '@salesforce/schema/Account.Rating'
import INDUSTRY from '@salesforce/schema/Account.Industry'
import PHONE from '@salesforce/schema/Account.Phone'
import { ShowToastEvent } from 'lightning/platformShowToastEvent'

export default class Pip_CreateRecordUsingRecordForm extends LightningElement {

    objectName = ACCOUNT_OBJ;
    fields = [NAME, ANNUALREVENUE, RATING, INDUSTRY, PHONE];

    successhandler(event){
        console.log('Record Id : '+event.detail.id)
    const toastMsg = new ShowToastEvent({
        title:'Account Created',
        message:'Record created Successfully..!',
        variant:'success'
    });
    this.dispatchEvent(toastMsg);
    }
       
}