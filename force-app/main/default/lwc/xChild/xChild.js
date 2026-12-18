import { LightningElement } from 'lwc';

export default class XChild extends LightningElement {

    handleChange(event){
        const enteredname =event.target.value;
        const demoevent = new CustomEvent('mydemocustomevent', {
            detail : enteredname
        });
        this.dispatchEvent(demoevent);
    }
}