import { LightningElement, api, wire } from 'lwc';
import getChildDetails from '@salesforce/apex/vmsAccountClass.getChildDetails';

export default class CommunicationP2C_Child extends LightningElement {

    @api recordId
    contactData
    renderedCallback(){
    getChildDetails( {recId:this.recordId}) 
    .then((result)=>{
        console.log("Child Recieved Record Id"+this.recordId)
        this.contactData = result
        // console.log("Contacts >>>>>> "+JSON.stringify(this.contacts))
        // console.log("Contacts >>>>>> "+this.contacts)
        // this.count= Object.keys(this.contacts).length;
        // console.log("Contacts count is >>>>>> "+this.count)
    }).catch((error)=>{
       console.error(error) 
    })
    }
}




// connectedCallback(){
//     @wire (getChildDetails, {recId:'$recordId'})
//     contactHandler(){
//         const {data,error} = value;
//         if(data){
//             console.log('Contact Records>>>>'+JSON.stringify(data));
//             this.contactData = data;
//         }
//         if(error){
//             console.error(error)
//         }
//     }
//     }