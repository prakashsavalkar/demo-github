import { LightningElement } from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent'

export default class NotificationTOAST extends LightningElement {

    toastHandler(){
      const event = new ShowToastEvent({
            title:'Success!!!',
            message:'Account Created Succesfully!!!',
            variant:'Success'
        })
        this.dispatchEvent(event)
    }
    errorHandler(){
        const event = new ShowToastEvent({
            title:'Error!!!',
            message:'Account Creation Failed!!!',
            variant:'Error'
        })
        this.dispatchEvent(event)
    }
}