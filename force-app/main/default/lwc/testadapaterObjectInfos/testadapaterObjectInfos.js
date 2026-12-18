import {LightningElement, wire} from 'lwc';
import {getObjectInfos} from 'lightning/uiObjectInfoApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import OPPORTUNITY_OBJECT from '@salesforce/schema/Opportunity';

export default class GetObjectInfosExample extends LightningElement {
    objectInfos
    @wire(getObjectInfos, {objectApiNames:[ACCOUNT_OBJECT, OPPORTUNITY_OBJECT]})
    objectInfosHandlerr({data}){
        if(data){
            console.log(data)
            this.objectInfos = data
        }
    }
}