import { LightningElement, api } from 'lwc';

export default class Pipchild extends LightningElement {

    @api message
    msgToParent;

    msg1Handler(event) {
        this.msgToParent = event.target.value;
        console.log('msg1Handler ' + this.msgToParent);
        const msg2 = new CustomEvent('mycusteve', {
            detail: this.msgToParent
        });
        this.dispatchEvent(msg2);
    }

    connectedCallback() {
        console.log('Child connectedCallback Called..!');
    }

    renderedCallback() {
        console.log('Child renderedCallback Called..!');
    }


}