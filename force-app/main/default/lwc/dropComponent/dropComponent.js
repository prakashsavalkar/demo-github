import { LightningElement, track, wire } from 'lwc';
import NAME_FIELD from '@salesforce/schema/Account.Name'
import INDUSTRY_FIELD from '@salesforce/schema/Account.Industry'
import RATING_FIELD from '@salesforce/schema/Account.Rating'
import ANNUAL_REVENUE_FIELD from '@salesforce/schema/Account.AnnualRevenue'
import TYPE_FIELD from '@salesforce/schema/Account.Type'
import NUMBER_OF_EMP_FIELD from '@salesforce/schema/Account.NumberOfEmployees'
import getChildDetails from '@salesforce/apex/AccountControllerDemo.getChildDetails'
import getOpportunities from '@salesforce/apex/AccountControllerDemo.getOpportunities'
import { getRelatedListCount } from 'lightning/uiRelatedListApi'

export default class DropComponent extends LightningElement {

    @track columns = [
        { label: 'Name', fieldName: 'Name' },
        { label: 'Phone', fieldName: 'Phone', type: 'phone'},
        { label: 'Email', fieldName: 'Email', type: 'email'},
    ]
    fields = [NAME_FIELD, INDUSTRY_FIELD, RATING_FIELD, ANNUAL_REVENUE_FIELD, TYPE_FIELD, NUMBER_OF_EMP_FIELD]
    @track accountId;
    @track count
    contacts
    opportunities
    @track message='Drop Account here..!'
    dropElement(event){
        this.accountId = event.dataTransfer.getData("account_id")
        this.message=''
        console.log("Account Id is >>>>>>>> "+JSON.stringify(this.accountId))
        this.callApex()
    }
    allowDrop(event){
        event.preventDefault();
    }
    callApex(){
        getChildDetails({accountId:this.accountId})
        .then((result)=>{
            this.contacts = result
            console.log("Contacts >>>>>> "+JSON.stringify(this.contacts))
            console.log("Contacts >>>>>> "+this.contacts)
            this.count= Object.keys(this.contacts).length;
            console.log("Contacts count is >>>>>> "+this.count)
        }).catch((error)=>{
           console.error(error) 
        })
        getOpportunities({accountId:this.accountId})
        .then((result)=>{
            this.opportunities = result
            console.log("opportunities >>>>>> "+JSON.stringify(this.opportunities))   
        }).catch((error)=>{
           console.error(error) 
        })
    }
    
}


// As with all drag-related events, the event's dataTransfer property will hold the data that is being dragged. 
// The getData() method may be used to retrieve the data again.
// In a web page, you should call the preventDefault() method of the event if you have accepted the drop, 
// so that the browser's default handling is not triggered by the dropped data as well.
// the drop event handler for the drop zone, we handle moving the draggable element from the original container to the drop zone.
// the dragover event handler for the target container, we call event.preventDefault(), which enables it to receive drop events.