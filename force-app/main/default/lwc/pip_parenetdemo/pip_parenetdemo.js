import { LightningElement } from 'lwc';

export default class Pip_parenetdemo extends LightningElement {
    msgFromParent;
    msgFromChild;
    msghandler(event){
        this.msgFromParent = event.target.value;
        console.log('Msg parent'+msgFromParent)
    }

    handleMessage(event){
        this.msgFromChild = event.detail;
        console.log('this.msgFromChild '+this.msgFromChild);
    }
}