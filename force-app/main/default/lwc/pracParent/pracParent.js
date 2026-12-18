import { LightningElement } from 'lwc';

export default class PracParent extends LightningElement {
parentMsg;
childMsg;
selectedValue;



    get options() {
        return [
            {label : 'Name', value : 'name'},
            {label : 'Email', value : 'email'}
        ];
    }

    handleMsg(event){
        this.parentMsg = event.target.value;
    }
    handleChildMsg(event){
        this.childMsg = event.detail;
    }

    selectedFieldType = '';
    showNameField = false;
    showEmailField = false;
    handleChange(event){
        this.selectedValue = event.target.value;
        console.log('selectedValue ::::::::> '+this.selectedValue);
        this.selectedFieldType = event.detail.value;
        console.log('selectedFieldType ::::::::> '+this.selectedFieldType);
        this.showNameField = this.selectedValue === 'name';
        this.showEmailField = this.selectedValue === 'email';
    }
}