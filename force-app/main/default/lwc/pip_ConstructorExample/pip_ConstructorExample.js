import { LightningElement } from 'lwc';

export default class Pip_ConstructorExample extends LightningElement {

    greetings = 'Hello...!'
    constructor(){
        console.log('Inside Constructor')
        super();
        // Initialize class property / set default values for the component's property by assigning values to prop in the constructor()
        this.greetings = 'Welcome...!';
    }
}