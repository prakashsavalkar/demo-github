import { LightningElement, api, track, wire } from 'lwc';
import Id from '@salesforce/user/Id'; // Get the logged-in user's ID
import USERNAME from '@salesforce/schema/User.Name'; // Get the logged-in user's username
import USER_EMAIL from '@salesforce/schema/User.Email'; // Get the logged-in user's email
import USER_FIRSTNAME from '@salesforce/schema/User.FirstName'; // Get the logged-in user's first name
import USER_LASTNAME from '@salesforce/schema/User.LastName'; // Get the logged-in user's last name
import { getRecord } from 'lightning/uiRecordApi';

const fields  = [USER_ID, USERNAME, USER_EMAIL, USER_FIRSTNAME, USER_LASTNAME];

export default class Fechild extends LightningElement {

    userId = Id;
    
    @api parentMessage
    childMsg;
    @track dataform = {};

    @wire(getRecord, { recordId: '$userId', fields})
    currentUserInfo({data, error}){
        if(data){
            this.dataform.username = data.fields.Name.value;
            this.dataform.userEmail = data.fields.Email.value;
            this.dataform.userFirstName = data.fields.FirstName.value;
            this.dataform.userLastName = data.fields.LastName.value;
        }
        else if(error){
            this.error = error ;
            console.log('Error ::::::::> ',this.error);
        }
    }

    connectedCallback(){
     
    }

    
    childMessage(event){
        this.childMsg = event.target.value;
        console.log('Entered Msg ==> '+this.childMsg);
      /*  const demoeve = new CustomEvent('childeve',{
            detail : this.childMsg
        })
        this.dispatchEvent(demoeve);*/

        this.dispatchEvent(new CustomEvent('childeve',{
            detail:this.childMsg
        }))

    }

    @api childComponentMethod(){
        console.log('Child component method called from parent compoenent......!');
        this.dispatchEvent(new CustomEvent('submitbuttondata',{
            detail:this.dataform
        }))
    }
}