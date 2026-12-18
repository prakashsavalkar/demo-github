import { LightningElement, wire, track,api } from 'lwc';
import fetchAccounts from '@salesforce/apex/accountController.fetchAccounts';
import { NavigationMixin } from 'lightning/navigation'
import { deleteRecord } from 'lightning/uiRecordApi'
import { ShowToastEvent } from 'lightning/platformShowToastEvent'
import ACCOUNT_OBJECT from '@salesforce/schema/Account'
import findAccounts from '@salesforce/apex/AccountControllerDemo.findAccounts'
import { refreshApex } from '@salesforce/apex';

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
    wireRefreshPage
    wiredRecords
    @api recordId;
    @api searchKey=''
    
    @wire(fetchAccounts, {objectApiName : ACCOUNT_OBJECT})
    accountHandler(value){
        this.wireRefreshPage = value
        const {data, error} =value
        if(data){
            this.accRecords = data
            console.log("Account Records >>>>>>> "+JSON.stringify(this.accRecords))
        }
        if(error){
          console.error(error)  
        }
    }
    searchHandler(event){
        this.searchKey = event.target.value
        findAccounts({searchKey:this.searchKey})
        .then(response=>{
            this.accRecords = response
        })
        .catch(error=>{
            console.error(error)
        })
    }
        navigateToNewRecord(){this[NavigationMixin.Navigate]({
            type:'standard__objectPage',
            attributes:{
                objectApiName:'Account',
                actionName:'new'
            }
            })
            return refreshApex(this.wiredRecords)
        }
        refreshData(){
            refreshApex(this.wireRefreshPage)
        }    
    handleRowAction(event) {
        let action = event.detail.action.name;
        this.record = event.detail.row
        console.log("row action data >>>>>> "+JSON.stringify(this.record))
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
                    objectApiName:'Account',
                    actionName: 'edit'
                },
            });
        }
        else if(action == 'delete'){
            deleteRecord(this.record.Id).then((result)=>{
                this.loading = false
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
        return refreshApex(this.wireRefreshPage)
    }

}