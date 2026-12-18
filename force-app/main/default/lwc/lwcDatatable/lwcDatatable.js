import { LightningElement,track,wire } from 'lwc';
import fetchAccounts from '@salesforce/apex/accountController.fetchAccounts';
export default class LwcDatatable extends LightningElement {
    @track accRecords;
    @track error;
    @track columns= [
        { label: 'Account Name', fieldName: 'Name' },
        { label: 'Phone', fieldName: 'Phone'},
        { label: 'Industry', fieldName: 'Industry'}
    ];

        @wire(fetchAccounts)
        result({error, data}) {
            if(data){

                this.accRecords = data;

            }
            else if (error){

                this.error = error;
                this.accRecords = undefined;

            }
} 
}