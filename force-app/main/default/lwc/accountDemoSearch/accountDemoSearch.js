import { LightningElement, track } from 'lwc';
import findAccounts from '@salesforce/apex/AccountControllerDemo.findAccounts'
import { NavigationMixin } from 'lightning/navigation'
import { deleteRecord } from 'lightning/uiRecordApi'
import { ShowToastEvent } from 'lightning/platformShowToastEvent'
import { refreshApex } from '@salesforce/apex';

export default class AccountDemoSearch extends NavigationMixin(LightningElement) {

    searchKey=''
    @track accounts=[]
    timer
    @track loading = false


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
    
    searchHandler(event){
        window.clearTimeout(this.timer)
        this.searchKey = event.target.value
        this.loading = true
        console.log("Search Key >>>>>> "+this.searchKey)
        this.timer=setTimeout(() => {
            this.callApex()
        }, 2000);
    }

    callApex(){
        findAccounts({searchKey:this.searchKey})
        .then((result)=>{
            this.accounts = result
            this.loading = false
            console.log("Account Records >>>>>>> "+JSON.stringify(this.accounts))  
            
        }).catch((error)=>{
           console.error(error)
           this.loading = false
        })
    }
    
    handleRowAction(event) {
        let action = event.detail.action.name;
        this.record = event.detail.row
        if(action == 'view'){                   //View row action event handled 
            this[NavigationMixin.Navigate]({
                type: 'standard__recordPage',
                attributes: {
                    recordId: this.record.Id,
                    actionName: 'view'
                },
            });
        }
        else if(action == 'edit'){             //Edit row action event handled 
            this[NavigationMixin.Navigate]({
                type: 'standard__recordPage',
                attributes: {
                    recordId: this.record.Id,
                    actionName: 'edit'
                },
            });
        }
        else if(action == 'delete'){
            deleteRecord(this.record.Id).then((result)=>{          //Edit row action event handled 
                console.log("Delete Record Result is"+result)
                this.ShowToast("Success!!", "Deleted Successfully!!", "success")
               refreshApex(this.accounts);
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