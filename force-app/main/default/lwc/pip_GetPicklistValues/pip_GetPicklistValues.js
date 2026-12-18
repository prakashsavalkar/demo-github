import { LightningElement, wire } from 'lwc';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import INDUSRTY_FIELD from '@salesforce/schema/Account.Industry';
import ACCOUNT_OBJECT from '@salesforce/schema/Account'

export default class Pip_GetPicklistValues extends LightningElement {
    
    selectedIndustry = '';
    industryOptions=[]
    
    @wire(getObjectInfo, {objectApiName:ACCOUNT_OBJECT})
    objectInfo
    
    @wire(getPicklistValues, {recordTypeId:"$objectInfo.data.defaultRecordTypeId", fieldApiName:INDUSRTY_FIELD})
    industryPickList({data, error}){
        if(data){
            console.log(data)
            this.industryOptions = data.values;
        }
        if(error){
            console.error(error)
        }
    }
    handleChange(event) {
        this.selectedIndustry = event.target.value;
    }

    
}