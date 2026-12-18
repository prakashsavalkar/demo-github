import { LightningElement, api } from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';

import ACCOUNT_OBJECT from '@salesforce/schema/Account'
import NAME_FIELD from '@salesforce/schema/Account.Name'
import RATING_FIELD from '@salesforce/schema/Account.Rating'
import TYPE_FIELD from '@salesforce/schema/Account.Type'
import ANNUAL_REVENUE_FIELD from '@salesforce/schema/Account.AnnualRevenue'
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry'
import PHONE_FIELD from '@salesforce/schema/Account.Phone'

export default class RecordFormDemo extends LightningElement {
    @api recordId
    @api objectApiName
    objectname = ACCOUNT_OBJECT
    fieldset = [NAME_FIELD,RATING_FIELD,TYPE_FIELD,ANNUAL_REVENUE_FIELD,INDUSTRY_FIELD,PHONE_FIELD];
    recordId = '0012w00001ZmNMJAA3'
    successHandler(event){
        console.log(event.detail.id)
        const toastEvent = new ShowToastEvent({
            title:"Account Created",
            message:"Record ID: "+ event.detail.id,
            variant:"Success",
        })
        this.dispatchEvent(toastEvent)
    }
}