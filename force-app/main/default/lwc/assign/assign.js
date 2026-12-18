import { LightningElement } from 'lwc';
import ACCOUNT_OBJ from '@salesforce/schema/Account'
import NAME from '@salesforce/schema/Account.Name'
import RATING from '@salesforce/schema/Account.Rating'
import ANNUAL_REVENUE from '@salesforce/schema/Account.AnnualRevenue'
import { ShowToastEvent } from 'lightning/platformShowToastEvent'

export default class Assign extends LightningElement {

    fieldset = [NAME, RATING, ANNUAL_REVENUE];
    objectApiName = ACCOUNT_OBJ;
    accountId
    successHandler(event) {
        this.accountId = event.detail.id;
        console.log('Account Id' + this.accountId)
        const msg = new ShowToastEvent({
            title: 'Success',
            message: 'Account Created Successfully...!',
            variant: 'Success'
        });
        this.dispatchEvent(msg)
    }
}