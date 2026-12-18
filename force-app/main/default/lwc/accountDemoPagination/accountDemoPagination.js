import { LightningElement, wire, track } from 'lwc';
import fetchAccounts from '@salesforce/apex/accountController.fetchAccounts';
import { NavigationMixin } from 'lightning/navigation'
import { deleteRecord } from 'lightning/uiRecordApi'
import { ShowToastEvent } from 'lightning/platformShowToastEvent'
import { getListUi } from 'lightning/uiListApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account'

export default class AccountDemoRev extends NavigationMixin(LightningElement) {
    
    action = [
        { label: 'View', name: 'view' },
        { label: 'Edit', name: 'edit' },
        { label: 'Delete', name: 'delete' }
    ]
    @track columns = [
        { label: 'Name', fieldName: 'Name' },
        { label: 'Type', fieldName: 'Type'},
        { label: 'Industry', fieldName: 'Industry'},
        { label: 'Rating', fieldName: 'Rating'},
        { label: 'AnnualRevenue', fieldName: 'AnnualRevenue', type: 'Currency' },
        { label: 'Action',
            type: 'action',
            initialWidth:'50px',
            typeAttributes: { 
                rowActions: this.action 
            }
        }
    ]
    data = []
    accRecords = []
    rowOffset = 0;

    account = []
    pageToken = null
    nextPageToken = null
    previousPageToken = null
    @wire(getListUi, {objectApiName:ACCOUNT_OBJECT, 
                    listViewApiName:'AllAccounts', 
                    pageSize:5, 
                    pageToken:'$pageToken'})
    listViewHandler({data, error}){
        if(data){
            console.log(JSON.stringify(data))
            this.account = data.records.records
            // this.nextPageToken = data.records.nextPageToken
            // this.previousPageToken = data.records.previousPageToken
        }   
        if(error){
            console.error(error)
        }
    }

    // @wire(fetchAccounts)   
    // result({error, data}) {
    //     if(data){
    //         this.accRecords = data;
    //         console.log("Fetched Data---->"+JSON.stringify(data))
    //     }
    //     else if (error){
    //         this.error = error;
    //         this.accRecords = undefined;
    //     }
    // }
        increaseRowOffset() {
            this.rowOffset += 100;
        }
        navigateToNewRecord(){this[NavigationMixin.Navigate]({
            type:'standard__objectPage',
            attributes:{
                objectApiName:'Account',
                actionName:'new'
            }
            })
        }
    handleRowAction(event) {
        let action = event.detail.action.name;
        this.record = event.detail.row
        if(action == 'view'){
            this[NavigationMixin.Navigate]({
                type: 'standard__recordPage',
                attributes: {
                    recordId: this.record.Id,
                    actionName: 'view'
                },
            });
        }
        else if(action == 'edit'){
            this[NavigationMixin.Navigate]({
                type: 'standard__recordPage',
                attributes: {
                    recordId: this.record.Id,
                    actionName: 'edit'
                },
            });
        }
        else if(action == 'delete'){
            deleteRecord(this.record.Id).then((result)=>{
                console.log("Delete Record Result is"+result)
                this.ShowToast("Success!!", "Deleted Successfully!!", "success")
            }).catch(error=>{
                console.error(error)
                this.ShowToast("Error!!", "Error occured while deleting the record!!", "error")
            })
        }
    }
    ShowToast(title, message, variant){
        this.dispatchEvent(new ShowToastEvent({
            title,
            message,
            variant
        }))
    }
}