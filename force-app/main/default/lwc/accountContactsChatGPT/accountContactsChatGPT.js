import { LightningElement, wire } from 'lwc';
import getAccountsWithContacts from '@salesforce/apex/geoAPIFIlwc.getAccountsWithContacts';

export default class AccountContactsChatGPT extends LightningElement {
    accounts;
    error;

    @wire(getAccountsWithContacts)
    wiredAccounts({ error, data }) {
        if (data) {
            this.accounts = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.accounts = undefined;
        }
    }
}