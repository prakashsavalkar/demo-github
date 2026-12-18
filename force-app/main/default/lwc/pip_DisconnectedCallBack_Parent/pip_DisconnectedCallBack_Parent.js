import { LightningElement } from 'lwc';

export default class Pip_DisconnectedCallBack_Parent extends LightningElement {

    show = true
    handleVisibility(){
        this.show = !this.show; 
    }
}