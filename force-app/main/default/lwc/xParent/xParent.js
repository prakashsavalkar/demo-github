import { LightningElement, track } from 'lwc';

export default class XParent extends LightningElement {

    @track message
    handleCustomEvent(event){
        const recValue = event.detail;
        this.message = recValue;
    }
}