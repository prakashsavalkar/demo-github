import { LightningElement } from 'lwc';
import fetchAccounts from '@salesforce/apex/PipController.fetchAccounts'
import getAccounts from '@salesforce/apex/PipController.getAccounts'
import NAME from '@salesforce/schema/Account.Name'
import TYPE from '@salesforce/schema/Account.Type'
import INDUSTRY from '@salesforce/schema/Account.Industry'
import RATING from '@salesforce/schema/Account.Rating'
import ANNUAL_REVENUE from '@salesforce/schema/Account.AnnualRevenue'

const COLUMNS = [
    {label:'Account Name', fieldName:'Name', type:'text'},
    {label:'Type', fieldName:'Type', type:'text'},
    {label:'Industry', fieldName:'Industry', type:'text'},
    {label:'Rating', fieldName:'Rating', type:''},
    {label:'Annual Revenue', fieldName:'AnnualRevenue', type:'currency'},
];

export default class Pip_ImperativeDemo extends LightningElement {

    column = COLUMNS;
    accounts;
    searchkey = '';

    connectedCallback(){
        getAccounts()
        .then(result=>{
            this.accounts = result;
        })
        .catch(error=>{
            console.log('Error'+error);
        })
    }

    searchHandler(event){
        this.searchkey = event.target.value;
        this.getAccount();
    }
    getAccount(){
    fetchAccounts({searchKey:this.searchkey})
    .then(result=>{
        this.accounts = result;
        console.log('Searched Accounts ===> '+JSON.stringify(this.accounts));
    })
    .catch(error=>{
        console.log('Error'+error);
    })
   }
}