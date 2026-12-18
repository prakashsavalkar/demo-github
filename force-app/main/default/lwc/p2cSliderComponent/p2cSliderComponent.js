import { LightningElement, api } from 'lwc';

export default class P2cSliderComponent extends LightningElement {
    val=2
    changeHandler(event){
        this.val = event.target.value
    }

    @api resetSlider(){
        this.val=50
    }
    handleClick(event){
        this.val=50
    }
}