import { LightningElement, wire } from 'lwc';
import {getListUi} from 'lightning/uiListApi';
import CONTACT_OBJECT from '@salesforce/schema/Contact'
import { updateRecord } from 'lightning/uiRecordApi';

const COLS=[
    {label:'Id', fieldName:'Id'},
    {label:'Name', fieldName:'Name'},
    {label:'Title', fieldName:'Title', editable:true},
    {label:'Department', fieldName:'Department', editable:true}
]
export default class UpdateRecordFunction extends LightningElement {
    contacts=[]
    columns=COLS
    draftValues=[]
    @wire(getListUi, {objectApiName:CONTACT_OBJECT, listViewApiName:'AllContacts'})
    listViewHandler({data, error}){
        if(data){
            console.log(data)
            this.contacts = data.records.records.map(item=>{
                return{
                    "Id":item.fields.Id.value,
                    "Name":item.fields.Name.value,
                    "Title":item.fields.Title.value,
                    "Department":item.fields.Department.value
                }
            })
            
        }
        if(error){
            console.error(error)
        }
    }
    handleSave(event){
        console.log(JSON.stringify(event.detail.draftValues))
        const recordInputs = event.detail.draftValues.map(draft=>{
            const fields={...draft} //passing each draft to the fields
            return {fields:fields}  // map the fields 
            // below are the draft values when we just updated the records which are awaiting to update to salesforce database
            //[{"Title":"Developer","Id":"0032w00000muMZZAA2"},
            //{"Title":"Admin","Id":"0032w00000muMZaAAM"}]
            
        })
        console.log(recordInputs)
        const promises = recordInputs.map(recordInput=>updateRecord(recordInput))
        Promise.all(promises).then(()=>{
            console.log('Contact Updated Successfully')
            this.draftValues=[]
        }).catch(error=>{
            console.error("Error while updating the record", error)
        })
        
    }
}