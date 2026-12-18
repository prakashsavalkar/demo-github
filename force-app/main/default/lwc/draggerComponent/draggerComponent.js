import { LightningElement, wire } from 'lwc';
import getAccountsDrag from '@salesforce/apex/AccountControllerDemo.getAccountsDrag'
export default class DraggerComponent extends LightningElement {

    @wire(getAccountsDrag) accounts;
    handleDragStart(event){
        event.dataTransfer.setData("account_id", event.target.dataset.item)
    }
}

// Each drag event has a dataTransfer property that holds the event's data.
// The setData() method is used to add an item to the drag data. 
// the dragstart event handler, we get a reference to the element that the user dragged