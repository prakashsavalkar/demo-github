import { LightningElement, track, api } from 'lwc';
import getChildDetails from '@salesforce/apex/AccountControllerDemo.getChildDetails';

export default class AccountContactDetails extends LightningElement {

    contactData = '0032w00000y5mBLAAY';
    @api recordId;
    action = [
        { label: 'View', name: 'view' },
        { label: 'Edit', name: 'edit' },
        { label: 'Delete', name: 'delete' }
    ]
    @track columns = [
        { label: 'Name', fieldName: 'Name' },
        { label: 'Phone', fieldName: 'Phone', type: 'Phone'},
        { label: 'Email', fieldName: 'Email', type: 'Email'},
        { label: 'Action',
            type: 'action',
            initialWidth:'50px',
            typeAttributes: { 
                rowActions: this.action 
            }
        }
    ]
    // connectedCallback(){
    // getChildDetails({recId:recordId})
    // .then(res =>{ 
    //     let tempRecords = res;
    //     console.log("recordId:"+this.recordId)
    //     console.log("tempRecords:"+JSON.stringify(tempRecords))

    //     let temp = tempRecords.map(row =>{
    //         return Object.assign({ConName :row.Contacts})
    //     })

    //     temp.forEach(element => {
    //         this.conTempArray =element.ConName;
    //         console.log("Con array:"+(this.conTempArray));
            
    //     });

    //        this.contactData = this.conTempArray;
    // })
    // .catch(error=> {
    //     console.log("error:"+JSON.stringify(error));
    // })
    // }
}