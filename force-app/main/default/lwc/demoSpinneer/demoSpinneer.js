import { LightningElement } from 'lwc';

export default class DemoSpinneer extends LightningElement {
    isLoading = false;
        connectedCallback(){
        this.isLoading = true;
    }
}