import { LightningElement, wire } from 'lwc';
import getAccounts from '@salesforce/apex/AccountControllerDemo.getAccounts'
import ACCOUNT_OBJECT from '@salesforce/schema/Account'
export default class DemoA extends LightningElement {

accounts = []    
@wire(getAccounts, {objectApiName : ACCOUNT_OBJECT})
accountHandler(value){
    const {data,error} = value
    if(data){
        this.accounts = data
    }
    if(error){
        console.error(error)
    }
}

}