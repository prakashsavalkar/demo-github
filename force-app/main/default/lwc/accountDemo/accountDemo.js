import { LightningElement, wire, track } from 'lwc';
import findAccounts from '@salesforce/apex/AccountControllerDemo.findAccounts'
import fetchAccounts from '@salesforce/apex/AccountControllerDemo.fetchAccounts'
import ACCOUNT_OBJECT from '@salesforce/schema/Account'

export default class AccountDemo extends LightningElement {

    searchKey=''
    accounts = []
    timer

    @wire(fetchAccounts, {
        objectApiName:ACCOUNT_OBJECT,
    
    })
    vendorHandler(value){
        this.wireRefreshPage = value;
        const {data,error} = value;
        if(data){
        console.log('vendor Records>>>>'+JSON.stringify(data));
        this.Accounts = data;
    }
             if(error){
             console.error(error)
        }
        }

    searchhandler(event){
        this.searchKey = event.target.value 
        findAccounts({searchKey:this.searchKey})
        .then(result=>{
            this.accounts = result
        })
        .catch(error=>{
            console.error(error)
        })
     }
    navigateToNewRecord(){
        this[NavigationMixin.Navigate]({
            type:'standard__objectPage',
            attributes:{
                objectApiName:'Account',
                actionName:'new'
            }
        })
    }
    greeting = 'Hello World';

  changeHandler(event) {
    this.greeting = event.target.value;
  }
    
}