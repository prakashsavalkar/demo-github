import { LightningElement, api } from 'lwc';
import ACCOUNT_OBJ from '@salesforce/schema/Account'

export default class Pip_View_RecordFormExample extends LightningElement {

    @api recordId;
    ObjectApiName = ACCOUNT_OBJ;


}