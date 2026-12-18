import { LightningElement, wire, api } from 'lwc';
import { getRecordUi } from 'lightning/uiRecordApi';

export default class GetRecordAdapter extends LightningElement {
    
    @api recordId
    formFields = [
        {fieldName:"Name", label:"Account Name"},
        {fieldName:"AccountNumber", label:"Account Number"},
        {fieldName:"Rating", label:"Rating"},
        {fieldName:"AnnualRevenue", label:"Annual Revenue"},
        {fieldName:"Fax", label:"Fax"},
        {fieldName:"Phone", label:"Phone"},
        {fieldName:"Status__c", label:"Status"},
        {fieldName:"BillingStreet", label:"Billing Street"},
        {fieldName:"BillingCity", label:"Billing City"},
        {fieldName:"BillingState", label:"Billing State"},
        {fieldName:"BillingPostalCode", label:"Pincode"},
        {fieldName:"BillingCountry", label:"Billing Country"}
    ]
    @wire(getRecordUi, {recordIds:'$recordId', layoutTypes:'Full', modes:'Edit'})
    accountRecordUiHandler({data, error}){
        if(data){
            console.log(data)
            this.formFields = this.formFields.map(item=>{
                return {...item, value:data.records[this.recordId].fields[item.fieldName].value}
            }) 
        }
        if(error){
            console.error(error)
        }
    }
   
}