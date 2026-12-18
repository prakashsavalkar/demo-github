import { LightningElement, api, wire, track } from 'lwc';
import getContact from '@salesforce/apex/PipController.getContact'
import updateAccount from '@salesforce/apex/PipController.updateAccount'
import upCon from '@salesforce/apex/PipController.upCon'
import { ShowToastEvent } from 'lightning/platformShowToastEvent'
import { refreshApex } from '@salesforce/apex'

const COLUMN = [{label:'First Name', fieldName:'FirstName', editable:'true'}, 
                {label:'Last Name', fieldName:'LastName', editable:'true'},
                {label:'Email', fieldName:'Email', editable:'true'}
            ];

export default class Pip_CustomForm extends LightningElement {

@api recordId;

@track contacts ={};
columns = COLUMN;
@wire(getContact,{rec:'$recordId'})
wireContacts
({data, error}){
    if(data){
        this.contacts = data[0];
        console.log('this.contacts ===> '+JSON.stringify(this.contacts)) 
    }
    else if (error){

    }
}
draftVal = []
async saveHandler(event){
    const updatedFields = event.detail.draftVal;
    try{
    const result = await updateAccount({data:updatedFields})
    this.dispatchEvent(
        new ShowToastEvent({
            title: 'Success',
            message: 'Accounts updated',
            variant: 'success'
        })
    );
    refreshApex(this.wireContacts);
    this.draftVal = [];
}
catch(error){
    console.log('error ==> '+error)
}
}
conFName
conLName
conEmail
// handlerFN(event){
//     this.conFName = event.target.value
// }

// handlerLN(event){
//     this.conLName = event.target.value
// }
// handlerEmail(event){
//     this.conEmail = event.target.value
// }

handleChange(event){
    if(event.target.label=='First Name'){
        this.conFName = event.target.value
        console.log('conFName ==> '+this.conFName)
    }
    if(event.target.label=='Last Name'){
        this.conLName = event.target.value
        console.log('conLName ==> '+this.conLName)
    }
    if(event.target.label=='Email'){
        this.conEmail = event.target.value
        console.log('conEmail ==> '+this.conEmail)
    }
}
uppCon = []
updateRecord(){
    upCon({fname:this.conFName, lname:this.conLName, email:this.conEmail, rec:this.recordId})
    .then(result => {
        this.uppCon = result;
        console.log('this.uppCon===> '+this.uppCon)
    })
    .catch(error => {
        console.log('Error ===> '+error)
    })
}
}