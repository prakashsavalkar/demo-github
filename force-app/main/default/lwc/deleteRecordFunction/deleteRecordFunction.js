import { LightningElement } from 'lwc';
import { deleteRecord } from 'lightning/uiRecordApi';
import { ShowToastEvent } from 'lightning/platformShowToastEvent'
import TotalAmount from '@salesforce/schema/Order.TotalAmount';

export default class DeleteRecordFunction extends LightningElement {
    recordId
    changeHandler(event){
        this.recordId = event.target.value
    }
    deleteHandler(event){
        deleteRecord(this.recordId).then((result)=>{
            console.log(result)
            this.ShowToast("Success!!", "Deleted Successfully!!", "success")
            this.template.querySelector('form.deleteForm').reset()

        }).catch(error=>{
            console.error(error)
            this.ShowToast("Error!!", "Error occured while deleting the record!!", "error")
        })
    }
    ShowToast(title, message, variant){
        this.dispatchEvent(new ShowToastEvent({
            title,
            message,
            variant
        }))
    }
}