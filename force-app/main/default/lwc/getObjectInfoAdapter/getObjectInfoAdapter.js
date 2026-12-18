import { LightningElement, wire } from 'lwc';
import {getObjectInfo, getObjectInfos} from 'lightning/uiObjectInfoApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account'
import OPPORTUNITY_OBJECT from '@salesforce/schema/Opportunity'

export default class GetObjectInfoAdapter extends LightningElement {
    @wire(getObjectInfo, {objectApiName:ACCOUNT_OBJECT})
    objectInfo
    
    objectApiNames = [ACCOUNT_OBJECT, OPPORTUNITY_OBJECT]
    @wire(getObjectInfos, {objectApiName:'$objectApiNames'})
    objectInfosHandler({data}){
        if(data){
            console.log(data)
        }
    }
    defaultRecordTypeId
    objectName
    @wire(getObjectInfo, {objectApiName:ACCOUNT_OBJECT})
    standardHandler({data, error})
    {
        if(data){
            console.log(data)
            this.defaultRecordTypeId = data.defaultRecordTypeId
            this.objectName = data.apiName
        }
        if(error){
            console.error(error)
        }
    }

}