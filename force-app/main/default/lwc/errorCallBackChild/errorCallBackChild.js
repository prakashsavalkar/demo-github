import { LightningElement } from 'lwc';

export default class ErrorCallBackChild extends LightningElement {

    connectedCallback(){
        throw new Error('Something went wrong...!');
    }
}