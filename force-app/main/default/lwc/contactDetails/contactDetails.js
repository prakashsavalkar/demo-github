import { LightningElement,api, track} from 'lwc';
import getChildDetails from '@salesforce/apex/vmsAccountClass.getChildDetails';
import { NavigationMixin} from 'lightning/navigation' ;
import contactDelete from '@salesforce/apex/vmsAccountClass.contactDelete';
import { refreshApex } from '@salesforce/apex';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';



export default class VmsContactDeatils extends NavigationMixin (LightningElement) {
  
    contactData = [];
    @api recordId;
    conTempArray =[];
    deletedrecordId;
    wireRefreshPage;

    
    connectedCallback(){
        getChildDetails( {recId:this.recordId}) 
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

    handleView(event){
        this.viewDetailsRecordId = event.target.value;
        console.log("Data:"+this.viewDetailsRecordId)
        var definition={
            componentDef:'c:contactsRecordViewPage',
           attributes:{
                recordId:this.viewDetailsRecordId 
    }
}
    this[NavigationMixin.Navigate]({
    type:'standard__webPage',
    attributes:{
       url:'/one/one.app#'+btoa(JSON.stringify(definition))//b to a method creates a base-64 encoded ASCII string from a string of binary data
    }
})
    }

    handleDelete(event){
        console.log('inside handale delete record Id>>')   
        this.deletedrecordId = event.target.value;  
        console.log('record Id>>'+event.target.value)   
        contactDelete({delId : this.deletedrecordId})
        .then(result=>{                      
            const evt = new ShowToastEvent({
                title: 'Success',
                message: 'Record deleted sucessfully'+this.deletedrecordId,
                variant: 'success',
                mode: 'dismissable'
            });
            this.dispatchEvent(evt);
           return refreshApex(this.wireRefreshPage)
        })
        .catch(error=>{
            console.error('error',error);
            const evt = new ShowToastEvent({
                title: 'Primary contact can not deleted',
                message: error.message,
                variant: 'error',
                mode: 'dismissable'
            });
            this.dispatchEvent(evt);
        })
    }

    contactHandler(value){
        this.wireRefreshPage = value;
        const {data,error} = value;
        if(data){
            console.log(data)
            this.candidate = data;
        }
        if(error){
            console.error(error)
        }
    }

  
        handleClick1(){
            this[NavigationMixin.Navigate]({
                type:'standard__objectPage',
                attributes:{
                    objectApiName:'Contact',
                    actionName:'new'
                }
             })
        }
}