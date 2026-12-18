import { LightningElement, api } from 'lwc';

export default class PracChild extends LightningElement {
@api msgfromparent;


    handleMsg(event){
        const childMsg = event.target.value;
        this.dispatchEvent(new CustomEvent('childevent',{
            detail : childMsg
        }))
    }
    
}