import { LightningElement, wire } from 'lwc';
import filteredAccountType from '@salesforce/apex/AccountControllerDemo.filteredAccountType'

export default class WireApexMethosWithParameters extends LightningElement {

    selectedType = ''
    @wire(filteredAccountType, {type:'$selectedType'})
    filteredAccounts

    get typeOptions() {
        return [
            { label: 'Customer - Channel', value: 'Customer - Channel' },
            { label: 'Customer - Direct', value: 'Customer - Direct' }
        ];
    }
    typeHandler(event){
        this.selectedType = event.target.value
    }
}