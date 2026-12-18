import { LightningElement, api } from 'lwc';

export default class AChildComp extends LightningElement {
    @api username
    @api recordid
    @api accounts

    handleChange(event){
        // event.preventDefault();
        const name = event.target.value;
        const selectEvent = new CustomEvent('mycustomevent', {
            detail: name
        });
       this.dispatchEvent(selectEvent);
    }

    constructor() {
        super();
        console.log('Child Constructor Called..!');
    }

    connectedCallback() {
        console.log('Child connectedCallback Called..!');
    }

    renderedCallback() {
        console.log('Child renderedCallback Called..!');
    }

    disconnectedCallback() {
        console.log('Child disconnectedCallback Called..!');
    }

    errorCallback(error, stack) {
        console.log('Child errorCallback Called..!');
        console.log('Error: ' + error);
        console.log('Stack: ' + stack);
    }
}