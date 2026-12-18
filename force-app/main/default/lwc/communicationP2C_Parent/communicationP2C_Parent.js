import { LightningElement, wire, api } from 'lwc';
import  getvmsAccountList  from '@salesforce/apex/vmsAccountClass.getvmsAccountList';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import getChildDetails from '@salesforce/apex/vmsAccountClass.getChildDetails';

export default class CommunicationP2C_Parent extends LightningElement {
    
    Accounts=[]
    @api recordId
    @wire(getvmsAccountList, {objectApiName:ACCOUNT_OBJECT})
    vendorHandler(value){
        const {data,error} = value;
        if(data){
            console.log('Account Records>>>>'+JSON.stringify(data));
            this.Accounts = data;
        }
        if(error){
            console.error(error)
        }
    }

    handleView(event){
        this.recordId = event.target.value
        console.log("recordId >>>>> "+this.recordId)
        getChildDetails( {recId:this.recordId}) 
        .then(res =>{ 
            this.contactData = res
            console.log("Contact RecordId"+this.recordId)
            console.log("Contact data"+JSON.stringify(this.contactData))
        })
        .catch(error=> {
            console.log("error:"+JSON.stringify(error));
        })
         
    }
}