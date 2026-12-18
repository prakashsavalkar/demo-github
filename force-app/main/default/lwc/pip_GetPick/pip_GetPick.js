import { LightningElement, wire } from 'lwc';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import ACCOUNT_OBJ from '@salesforce/schema/Account'
import RATING from '@salesforce/schema/Account.Rating'

export default class Pip_GetPick extends LightningElement {

    selectedRating = '';
    ratingOptions = [];
    @wire(getObjectInfo, { objectApiName: ACCOUNT_OBJ })
    objectInfo;

    @wire(getPicklistValues, { recordTypeId: '$objectInfo.data.defaultRecordTypeId', fieldApiName: RATING })
    IndustryPicklist({ data, error }) {
        if (data) {
            this.ratingOptions = data.values;
            console.log('IndustryPicklist ' +this.ratingOptions)
        }
        if (error) {
            console.error(JSON.stringify(error));
        }
    }
    
    handleChange(event) {
        this.selectedRating = event.target.value;
        console.log("handleChange selectedRating: " + this.selectedRating);
    }
}