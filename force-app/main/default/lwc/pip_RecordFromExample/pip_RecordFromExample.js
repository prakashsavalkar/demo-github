import { LightningElement, api } from 'lwc';
import NAME from '@salesforce/schema/Account.Name'
import ANNUALREVENUE from '@salesforce/schema/Account.AnnualRevenue'
import RATING from '@salesforce/schema/Account.Rating'

export default class Pip_RecordFromExample extends LightningElement {

    fields = [NAME, ANNUALREVENUE, RATING];
    
    @api recordId;
    @api objectApiName;
}