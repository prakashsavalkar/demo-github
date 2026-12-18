import { LightningElement, api } from 'lwc';
import ACCOUNT_OBJECT from '@salesforce/schema/Account'
import NAME_FIELD from '@salesforce/schema/Account.Name'
import RATING_FIELD from '@salesforce/schema/Account.Rating'
import TYPE_FIELD from '@salesforce/schema/Account.Type'
import ANNUAL_REVENUE_FIELD from '@salesforce/schema/Account.AnnualRevenue'
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry'
import PHONE_FIELD from '@salesforce/schema/Account.Phone'

export default class AccountViewPage extends LightningElement {
    objectApiName = ACCOUNT_OBJECT
    @api recordId;
    fieldset1 = [NAME_FIELD,RATING_FIELD,TYPE_FIELD,ANNUAL_REVENUE_FIELD,INDUSTRY_FIELD,PHONE_FIELD];
}