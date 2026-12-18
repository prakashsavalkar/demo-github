import { LightningElement, track } from 'lwc';
import saveAccount from '@salesforce/apex/createAccountController.saveAccountRecord';  //impoting apex class method
import {ShowToastEvent} from 'lightning/platformShowToastEvent';                       //impoting to show toast messages
export default class CreateAccount extends LightningElement {
@track Account_Name;
@track Account_Phone;
@track Account_Industry;
@track accName;
@track accPhone;
@track accIndustry;


handleNameChange(event){
this.Account_Name=event.target.value;
}
handlePhoneChange(event){
this.Account_Phone=event.target.value;
}
handleIndustryChange(event){
this.Account_Industry=event.target.value;
} 
handleSave(){
        saveAccount({Name: this.Account_Name,                                  
                 Phone: this.Account_Phone,
                 Industry: this.Account_Industry})
            .then(result => {
                    this.accName='';
                    this.accPhone='';
                    this.accIndustry='';
                    this.dispatchEvent(new ShowToastEvent({
                        title: 'Success',
                        message: 'Account created sucessfully!',
                        variant: 'Success',
                        mode: 'dismissable'
                     }),);
                    })
                    .catch(error =>{
                    this.error = error.message;
                    this.dispatchEvent(new ShowToastEvent({
                        title: 'Error!!',
                        message: 'this.error',
                        variant: 'success',
                    }),);
                });
                
}
}