import { LightningElement, track, wire, api } from 'lwc';
import getContacts from '@salesforce/apex/Demo_LWC_Practicse.getContacts'
import getWiredContacts from '@salesforce/apex/Demo_LWC_Practicse.getWiredContacts'


export default class DemoLWc extends LightningElement {
    @api record = '0012w000026JWsKAAW';
    accountsId
    contacts = '';
    @track contactObj = {};

    handleFirstName(event){
        this.contactObj.first_Name = event.target.value;
    }
    handleLastName(event){
        this.contactObj.Last_Name = event.target.value;
    }
    handleCompName(event){
        this.contactObj.Company_Name = event.target.value;
    }
    handleRole(event){
        this.contactObj.Role = event.target.value;
    }
    
    handleRecordID(event){
        this.accountsId = event.target.value;
        console.log('this.accountsId ::::::> '+this.accountsId);
    }

    handleSubmit(){
        console.log('this.contactObj 28 ::::> '+JSON.stringify(this.contactObj));
        getContacts({accId : this.accountsId})
        .then(result=>{
            this.contacts = result;
            console.log('this.contacts 32 :::::> '+JSON.stringify(this.contacts));
        })
        .catch(error=>{
            console.log('Error ::::::::> '+this.error)
        })
    }

    @wire(getWiredContacts)
    contactsss;

}