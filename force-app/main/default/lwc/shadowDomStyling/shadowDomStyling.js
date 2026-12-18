import { LightningElement } from 'lwc';

export default class ShadowDomStyling extends LightningElement {

    renderedCallback(){
        const style = document.createElement('style')
        style.innerText = `c-shadow-dom-styling .slds-button{
            color: greenyellow;
            background-color: black;
        }`
        this.template.querySelector('lightning-button').appendChild(style)
    }
}