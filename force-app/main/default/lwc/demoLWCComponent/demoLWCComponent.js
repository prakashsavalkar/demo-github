import { LightningElement } from 'lwc';
import getAccounts from '@salesforce/apex/AccountControllerDemo.getAccounts' 

export default class DemoLWCComponent extends LightningElement {

    accounts = ''
    connectedCallback(){
        getAccounts()
        .then(result => {
            this.accounts = result
            console.log('this.accounts >>>>>>>>> '+JSON.stringify(this.accounts))
        })
        .catch(error => {
            this.error = error
        });
    }
}