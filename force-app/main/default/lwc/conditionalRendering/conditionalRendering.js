import { LightningElement } from 'lwc';

export default class ConditionalRendering extends LightningElement {
    isVisible = false
    name
    handleClick(){
        this.isVisible = true
    }
    displayData(event){
        console.log(event)
        this.name = event.target.value
    }
    get mymethod(){
        return this.name === 'hello'
    }
}