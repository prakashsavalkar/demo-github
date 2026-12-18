import { LightningElement, wire } from 'lwc';
import searchAccount from '@salesforce/apex/feInsertRecord.searchAccount'
import getAccount from '@salesforce/apex/feInsertRecord.getAccount'
import getAccounts from '@salesforce/apex/feInsertRecord.getAccounts'

const columns = [
    {label : 'Account Name', fieldName : 'Name'},
    {label : 'Annual Revenue', fieldName : 'AnnualRevenue'}
]

export default class Fedatatable extends LightningElement {

    columns = columns;
    searchKey;
    accounts;
    
    
    @wire(getAccounts)
    searchedAccounts({data,error}){
        if(data){
            this.accounts = data;
            console.log('searchedAccounts 1 ==> '+JSON.stringify(data));
        }
        else if(error){
            console.log('Error ==> '+JSON.stringify(error));
        }
    }

  /*  connectedCallback(){
        getAccount()
        .then(result=>{
            this.accounts = result;
            console.log('getAccount 1 ==> '+JSON.stringify(result));
            })
            .catch(error => {
            console.log('Error ==> '+JSON.stringify(result.error));
            })
    } */

    searchHandler(event){
        this.searchKey = event.target.value;
        console.log('this.searchKey ==> '+this.searchKey);
        this.searchAcc();
    }

    searchAcc(){
    searchAccount({searchkey:this.searchKey})
    .then(result=>{
            this.accounts = result;
            console.log('searchedAccounts 2 ==> '+JSON.stringify(result));
            console.log('this.accounts ==> '+JSON.stringify(this.accounts));
    })
    .catch(error => {
            console.log('Error ==> '+JSON.stringify(result.error));
    })
}

}