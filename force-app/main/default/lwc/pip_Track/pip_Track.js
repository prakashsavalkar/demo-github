import { LightningElement, track } from 'lwc';

export default class Pip_Track extends LightningElement {

    @track person = {
        name:'Prakash',
        age:'30',
        gender:'male'
    }

    nameHandler(event){
        this.person.name = event.target.value;
        console.log('Changed name ===> '+this.person.name);
    }
    ageHandler(event){
        this.person.age = event.target.value;
        console.log('Changed age ===> '+this.person.age);
    }
    genderHandler(event){
        this.person.gender = event.target.value;
        console.log('Changed gender ===> '+this.person.gender);
    }

    @track names = ['Flows', 'Trigger', 'Batch', 'TestClasses'];
    name1Handler(event){
        this.names[0] = event.target.value
        console.log('Changed name ===> '+this.names[0]);
    }
}