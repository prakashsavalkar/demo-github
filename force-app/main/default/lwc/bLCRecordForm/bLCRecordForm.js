import { LightningElement, api} from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import NAME from '@salesforce/schema/Opportunity.Name';
import STAGE from '@salesforce/schema/Opportunity.StageName';
import CLOSEDATE from '@salesforce/schema/Opportunity.CloseDate';

export default class BLCRecordForm extends LightningElement {

    @api objectApiName;
    @api recordId;
    fieldx = [NAME, STAGE, CLOSEDATE];
    nameField = NAME;
    stageField = STAGE;
    closedateField = CLOSEDATE;
    handleSuccess(){
        this.dispatchEvent(new ShowToastEvent({
            title:'Success',
            Message:'Opportunity Created Successfully..!',
            variant:'Success'
        }))
    }
}