import { LightningElement, wire, track } from 'lwc';
import getAccounts from '@salesforce/apex/feInsertRecord.getAccounts'
const columns = [
    {label : 'Account Name', fieldName:'Name'},
    {label : 'Account Rating', fieldName:'Rating'},
    {label : 'Account Phone', fieldName:'Phone'}
];

export default class FedatatableUpdaterec extends LightningElement {
    
    columns = columns;
    @track accounts = {};

    @wire(getAccounts)
    fetchedAccounts(result){
    if(result.data){
        this.accounts = result.data;
        console.log('fetchedAccounts data ==> '+JSON.stringify(result.data));
    }
    else if(result.error){
        console.log('Error ==> '+JSON.stringify(error));
    }
    }
}