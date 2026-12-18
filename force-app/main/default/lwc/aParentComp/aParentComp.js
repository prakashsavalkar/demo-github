import { LightningElement, track } from 'lwc';
import findAccountsbyId from '@salesforce/apex/AccountControllerDemo.findAccountsbyId'

export default class AParentComp extends LightningElement {
    @track msg;

    recordId
    accounts = []
    name = 'Rudransh';
    handleRecordsId(event) {
        this.recordId = event.target.value;
        console.log('this.recordId >>>>>>> ' + this.recordId)

    }
    handleClick(event) {
        findAccountsbyId({ userId: this.recordId })
            .then(result => {
                console.log('result' + JSON.stringify(result));
                console.log('result' + result);
                this.accounts = result;
            })
    }


    handleCustomEvent(event) {
        const textVal = event.detail;
        this.msg = textVal;
    }

    constructor() {
        super();
        console.log('Parent Constructor Called..!');
    }

    connectedCallback() {
        console.log('Parent connectedCallback Called..!');
    }

    renderedCallback() {
        console.log('Parent renderedCallback Called..!');
    }
    
    disconnectedCallback() {
        console.log('Parent disconnectedCallback Called..!');
    }

    errorCallback(error, stack) {
        console.log('Parent errorCallback Called..!');
        console.log('Error: ' + error);
        console.log('Stack: ' + stack);
    }
}