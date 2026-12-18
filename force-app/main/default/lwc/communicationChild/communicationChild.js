import { LightningElement, track, wire, api } from 'lwc';
import getonlyChildDetails from '@salesforce/apex/vmsAccountClass.getonlyChildDetails';

export default class CommunicationP2C_Child extends LightningElement {

    recordId
    contactData = []
    // connectedCallback(){
    //     getChildDetails( {recId:this.recordId})
    //     .then(res =>{ 
    //         this.contactData = res.Contacts
    //         console.log("Contact RecordId >>>> "+this.recordId)
    //         console.log("Contact data >>>> "+JSON.stringify(this.contactData))
    //     })
    //     .catch(error=> {
    //         console.log("error:"+JSON.stringify(error));
    //     })
    // }
    @wire(getonlyChildDetails, {recId:'$recordId'})
    contactHandler({data,error}){
        if(data){
            console.log(data)
            this.contactData = data
            console.log("Contact RecordId >>>> "+this.recordId)
            console.log("Contact data >>>> "+JSON.stringify(this.contactData))
        }
        if(error){
            console.error(error)
        }
    }
    
}