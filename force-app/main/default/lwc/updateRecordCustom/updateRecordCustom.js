import { LightningElement, track} from 'lwc';
import getSingleAccount from '@salesforce/apex/feInsertRecord.getSingleAccount'
import updateAccount from '@salesforce/apex/feInsertRecord.updateAccount'
import { ShowToastEvent } from 'lightning/platformShowToastEvent';


export default class UpdateRecordCustom extends LightningElement {

    recordId;
    name;
    annualRevenue;
    account = {};
    updatedAcc = {};

    handleRecordId(event){
        this.recordId = event.target.value;
        console.log('this.recordId ==> '+this.recordId);
    }
    handleName(event){
        this.name = event.target.value;
    }
    handleAnnualRevenue(event){
        this.annualRevenue = event.target.value;
    }

    handleSubmit(){
        getSingleAccount({recId:this.recordId})
        .then(result => {
            this.account = result[0];
            console.log('result ==> '+JSON.stringify(result[0]));
            console.log('this.account ==> '+JSON.stringify(this.account));
        })
        .catch(error =>{
            console.log('Error ==> '+JSON.stringify(error));
        })
    }

    handleUpdate(){
        updateAccount({recId:this.recordId, Name:this.name, ar:this.annualRevenue})
        .then(result => {
            this.updatedAcc = result[0];
            console.log('result ==> '+JSON.stringify(result[0]));
            console.log('this.account ==> '+JSON.stringify(this.updatedAcc));
               this.dispatchEvent(new ShowToastEvent({
                    variant: 'success',
                    message: 'Account Updated successfully..!',
                    title: 'Success'
               }))
        })
        .catch(error =>{
            console.log('Error ==> '+JSON.stringify(error));
        })
    }

}