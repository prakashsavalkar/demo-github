import { LightningElement,api } from 'lwc';
import getPrimaryContact from '@salesforce/apex/vmsAccountClass.getPrimaryContact';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
 

export default class Vmsprimarycontact extends LightningElement {
    contactData = [];
    @api recordId;
    conTempArray =[];
    deletedrecordId;       
    connectedCallback(){
        getPrimaryContact( {recId:this.recordId}) 
        .then(res =>{ 
            let tempRecords = res;
            console.log("recordId:"+this.recordId)
            console.log("tempRecords:"+JSON.stringify(tempRecords))

            let temp = tempRecords.map(row =>{
                return Object.assign({ConName :row.Contacts})
            })

            temp.forEach(element => {
                this.conTempArray =element.ConName;
                console.log("Con array:"+(this.conTempArray));
                
            });

               this.contactData = this.conTempArray;
        })
        .catch(error=> {
            console.log("error:"+JSON.stringify(error));
        })
    }

    
 
    handledelete(){
        this.showErrorToast();
    }
   
    showErrorToast() {        
        const evt = new ShowToastEvent({
            title: 'Toast Error',
            message: 'Primary contact can not deleted',
            variant: 'error',
            mode: 'dismissable'
        });
        this.dispatchEvent(evt);
    }
}