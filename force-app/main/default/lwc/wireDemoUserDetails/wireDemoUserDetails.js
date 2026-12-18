import { LightningElement, wire } from 'lwc';
import Id from '@salesforce/user/Id';
import { getRecord } from 'lightning/uiRecordApi';
import USER_NAME from '@salesforce/schema/User.Name'
import USER_EMAIL from '@salesforce/schema/User.Email'
const columnName = [USER_NAME, USER_EMAIL]

export default class WireDemoUserDetails extends LightningElement {
    userId = Id
    //0052w000006kbXVAAY
    // @wire(adapter, adapterConfig)
    // property/function
    userDetail
    @wire(getRecord, {recordId:Id, fields:columnName})
    userDetailHandler({data, error})
    {
    if(data)
        {
            this.userDetail = data.fields
            console.log('this.userDetail ==> '+JSON.stringify(this.userDetail))
        }
    if(error)
        {
            console.error(error)
        }
    }

    @wire(getRecord, {recordId:Id, fields:columnName})
    userDetailProperty
}