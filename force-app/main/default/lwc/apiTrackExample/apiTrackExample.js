import { LightningElement, track, api } from 'lwc';

export default class ApiTrackExample extends LightningElement {

    @api title='Sample Example'
    itemName = 'Bike'
    handleClick(){
        this.itemName = 'Cycle'
        console.log("itemName is >>>>>>>>>> "+this.itemName)
    }
}