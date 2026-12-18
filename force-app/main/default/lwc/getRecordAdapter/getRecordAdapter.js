import { LightningElement, wire, api } from 'lwc';
import { getRecord, getFieldValue, getFieldDisplayValue } from 'lightning/uiRecordApi';
import NAME_FIELD from '@salesforce/schema/Account.Name'
import ANNUAL_REVENUE_FIELD from '@salesforce/schema/Account.AnnualRevenue';
import OWNER_NAME_FIELD from '@salesforce/schema/Account.Owner.Name'

export default class GetRecordAdapter extends LightningElement {
    name
    annualRevenue
    ownerName
    status
    @api recordId
    
    // @wire(getRecord,{recordId:'$recordId', fields:[NAME_FIELD, ANNUAL_REVENUE_FIELD, OWNER_NAME_FIELD]})
    // accountHandler({data, error}){
    //     if(data){
    //         console.log(data)
    //         this.name = data.fields.Name.displayValue ? data.fields.Name.displayValue:data.fields.Name.value
    //         this.annualRevenue = data.fields.AnnualRevenue.displayValue ? data.fields.AnnualRevenue.displayValue:data.fields.AnnualRevenue.value
    //         this.ownerName = data.fields.Owner.displayValue ? data.fields.Owner.displayValue:data.fields.Owner.value
    //     }
    //     if(error){
    //         console.error(error)
    //     }
    // }
    @wire(getRecord,{recordId:'$recordId', layoutTypes:['Full'], mode:['View']})
    accountHandler({data, error}){
        if(data){
            console.log(data)
            this.name = getFieldValue(data, NAME_FIELD)
            this.annualRevenue = getFieldDisplayValue(data, ANNUAL_REVENUE_FIELD)
            this.ownerName = getFieldValue(data, OWNER_NAME_FIELD)
        }
        if(error){
            console.error(error)
        }
    }
}