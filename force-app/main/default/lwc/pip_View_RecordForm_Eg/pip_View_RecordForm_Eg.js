import { LightningElement, api } from 'lwc';
import ACC_NAME from '@salesforce/schema/Account.Name'
import RATING from '@salesforce/schema/Account.Rating'
import ANNUAL_REVENUE from '@salesforce/schema/Account.AnnualRevenue'

export default class Pip_View_RecordForm_Eg extends LightningElement {

    @api objectApiName;
    @api recordId
    fieldset = [ACC_NAME, RATING, ANNUAL_REVENUE]
}