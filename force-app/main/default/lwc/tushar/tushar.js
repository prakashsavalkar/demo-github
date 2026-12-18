import { LightningElement, wire, track } from 'lwc';
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import getAccounts from '@salesforce/apex/lwcDemoPractice.getAccounts'
import updateAccounts from '@salesforce/apex/lwcDemoPractice.updateAccounts'
import insertAccounts from '@salesforce/apex/lwcDemoPractice.insertAccounts'


export default class Tushar extends LightningElement {

    message;
    msgFromChild;
    @track accounts;
    accName;
    accAnnualRevenue;
    accId;
    @track empData = {};
    
    handleParentText(event){
        this.message = event.target.value;
        console.log('message >>>>>>>>> '+this.message);
    }
    handleCustEvent(event){
       this.msgFromChild = event.detail;
    }

    accountDataRefresh;
    @wire(getAccounts)
    accountData(result){
        this.accountDataRefresh = result;
        if(result.data){
            this.empData = result.data[0];
            this.accId = result.data[0].Id;
            console.log("accId: " + JSON.stringify(result.data[0].Id));
            console.log("empData: " + JSON.stringify(result.data));
            console.log("empData[0]: " + JSON.stringify(result.data[0]));
        }
        else if(result.error){
            console.log("accountData: " + JSON.stringify(result.error));
        }
    }

    @wire(getAccounts)
    accounts

    handleName(event){
        this.accName = event.target.value;
        console.log('accName >>>>>>>> '+this.accName);
    
    }
    handleAnnualRevenue(event){
        this.accAnnualRevenue = event.target.value;
        console.log('accAnnualRevenue >>>>>>>> '+this.accAnnualRevenue);
    }
    handleSubmit(){
    updateAccounts({recId:this.accId, name:this.accName, annualRevenue:this.accAnnualRevenue})
    .then(result=>{
        console.log("handleClick result: " + JSON.stringify(result));
    })
    .catch(error=>{
        console.log("handleClick error: " + JSON.stringify(error));
    })
    }

    actName;
    actRevenue;
    handleNewName(event){
        this.actName = event.target.value;
    }
    handleNewAnnualRevenue(event){
        this.actRevenue = event.target.value;
    }
    

    actInserted;
    handleSave(){
        insertAccounts({name: this.actName, annualRevenue: this.actRevenue})
        .then(result=>{
            this.actInserted = result;
            console.log("actInserted: " + JSON.stringify(this.actInserted));
            console.log("handleSave result: " + JSON.stringify(result));
            this.dispatchEvent(new ShowToastEvent({
                title: "Success",
                message: "Account Created",
                variant: "success"
            }))
        })
        .catch(error=>{
            console.log("handleSave error: " + JSON.stringify(error));
        })
    }
}