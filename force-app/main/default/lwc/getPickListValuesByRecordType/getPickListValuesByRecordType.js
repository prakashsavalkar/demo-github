import { LightningElement, wire } from 'lwc';
import ACCOUNT_OBJECT from '@salesforce/schema/Account'
import { getPicklistValuesByRecordType, getObjectInfo } from 'lightning/uiObjectInfoApi';

export default class GetPickListValuesByRecordType extends LightningElement {
    ratingOptions
    industryOptions
    selectedIndustry
    selectedRating

    @wire(getObjectInfo, {objectApiName:ACCOUNT_OBJECT})
    objectInfo

    @wire(getPicklistValuesByRecordType, {objectApiName:ACCOUNT_OBJECT, recordTypeId:'$objectInfo.data.defaultRecordTypeId'})
    picklistHandler({data, error}){
        if(data){
            console.log(data)
            this.ratingOptions = this.generatePickList(data.picklistFieldValues.Rating)
            this.industryOptions = this.generatePickList(data.picklistFieldValues.Industry)
        }
        if(error){
            console.error(error)
        }
    }
    generatePickList(data){
        return data.values.map(item=>({"label":item.label, "value":item.value}))
    }
    handleChange(event){
        console.log(event.target.name +'==>' +event.target.value)
        if(event.target.name === 'rating'){
        this.selectedRating = event.target.value
            }
        if(event.target.name === 'industry'){
            this.selectedIndustry = event.target.value  
            }
        }        
}