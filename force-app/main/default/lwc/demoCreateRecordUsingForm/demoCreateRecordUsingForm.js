import { LightningElement } from 'lwc';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import ACCOUNT_NAME from '@salesforce/schema/Account.Name';
import RATING from '@salesforce/schema/Account.Rating';
import ANNUAL_REVENUE from '@salesforce/schema/Account.AnnualRevenue';

export default class DemoCreateRecordUsingForm extends LightningElement {

accountObject = ACCOUNT_OBJECT;
accfields = [ACCOUNT_NAME, RATING, ANNUAL_REVENUE];

handleAccountCreated(){
    
}
}