import { LightningElement } from 'lwc';
// import pushCase from '@salesforce/apex/insertCase.insertCasedemo'
import CASE_OBJECT from '@salesforce/schema/Case'
import STATUS from '@salesforce/schema/Case.Status'
import ORIGIN from '@salesforce/schema/Case.Origin'
import ACCOUNT_NAME from '@salesforce/schema/Case.AccountId'
import CONTACT_NAME from '@salesforce/schema/Case.ContactId'

export default class CaseLWC extends LightningElement {

    caseObject = CASE_OBJECT;
    caseFields = [STATUS, ORIGIN, ACCOUNT_NAME, CONTACT_NAME];

    handleCaseCreated(){

    }


  /*  nameHandler(event){
        this.name = event.target.value
        console.log('name*********'+this.name)
    }
    originHandler(event){
        this.origin = event.target.value
        console.log('or*********'+this.origin)
    }
    caseHandler(event){

        // pushCase({
        //    name: this.name, 
        //     origin: this.origin
        // }).then(result=> {

        // }).
    }*/
}