import { LightningElement, wire } from 'lwc';
import { createRecord } from 'lightning/uiRecordApi';
import CONTACT_OBJECT from '@salesforce/schema/Contact'
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class CreateRecordFunction extends LightningElement {

    formFields={}
    changeHandler(event){
        console.log(event)
        const {name, value} = event.target
        this.formFields[name]=value
    }
    createContact(){
        const recordInput = {apiName:CONTACT_OBJECT.objectApiName, fields:this.formFields}
        createRecord(recordInput).then(result=>{
        this.ShowToast('Success!!!',`contact created with Record ${result.id}`)
        this.template.querySelector('form.createForm').reset()
        this.formFields={}    
        }).catch(error=>{
            this.ShowToast('Error while creating record', error.body.message, 'error')
        })
    }
    ShowToast(title, message, variant){
        this.dispatchEvent(new ShowToastEvent({
            title, 
            message, 
            variant:variant || 'success'
        }))
    }
}