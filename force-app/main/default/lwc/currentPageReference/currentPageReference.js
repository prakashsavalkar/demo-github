import { LightningElement, wire } from 'lwc';
import { CurrentPageReference } from 'lightning/navigation'

export default class CurrentPReference extends LightningElement {

    @wire(CurrentPageReference)
    pageRef
    get pageReference(){
        return this.pageRef ? JSON.stringify(this.pageRef, null, 2) : '';
    }

    get pagecurReference(){
            return this.pageRef ? JSON.stringify(this.pageRef.state.c__name, null, 2) : '';
    }

    get pagerentReference(){
        return this.pageRef ? JSON.stringify(this.pageRef.state, null, 2) : '';
    }
}