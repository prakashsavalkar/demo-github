import { LightningElement, wire, track } from 'lwc';
import getAccounts from '@salesforce/apex/PipController.getAccounts'
import deleteSelectedRecord from '@salesforce/apex/PipController.deleteSelectedRecord'
import createAccount from '@salesforce/apex/PipController.createAccount'
import updateAccount from '@salesforce/apex/PipController.updateAccount'
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { refreshApex } from '@salesforce/apex';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import INDUSRTY_FIELD from '@salesforce/schema/Account.Industry';
import ACCOUNT_OBJECT from '@salesforce/schema/Account'
import getelectedRecord from '@salesforce/apex/PipController.getelectedRecord'

const actions = [{label:'Delete', name:'delete'},
                 {label:'Update', name:'update'}];

const columns = [
 {label:'Name', fieldName:'Name', editable:'true'},
 {label:'Annual Revenue', fieldName:'AnnualRevenue', type:'currency', editable:'true', cellAttributes: { alignment: 'left' }},
 {label:'Industry', fieldName:'Industry', type:'text', editable:'true'},
 {label:'Phone', fieldName:'Phone', type:'phone', editable:'true'},
 {label: 'Action', type: 'action', initialWidth:'100px', editable:'true', typeAttributes: { rowActions: actions }},   
 ];

export default class Pip_Create_Update_Delete extends LightningElement {

    // get options() {
    //     return [
    //             {label:'Agriculture', value:'agriculture'},
    //             {label:'Banking', value:'banking'},
    //             {label:'Construction', value:'construction'},
    //             {label:'Consulting', value:'consulting'},
    //             {label:'Education', value:'education'},
    //             ]
    // }
    // accName
    // accIndustry
    // accPhone
    // accAnnualRevenue
    data;
    openModal = false;
    column = columns;
    rowOffset = 0;
    draftValues = [];
    updateData = [];
    updateResult;
    
    selectedIndustry = '';
    industryOptions=[]

    accountData = {
        "RecordId":"",
        "Name":"",
        "Industry":"",
        "AnnualRevenue":"",
        "Phone":"",
    }

    @wire(getObjectInfo, {objectApiName:ACCOUNT_OBJECT})
    objectInfo
    


    @wire(getPicklistValues, {recordTypeId:"$objectInfo.data.defaultRecordTypeId", fieldApiName:INDUSRTY_FIELD})   //The defaultRecordTypeId allows you to set a default record type
    industryPickList({data, error}){
        if(data){
            console.log('data ===> '+data)
            this.industryOptions = data.values;
        }
        if(error){
            console.error(JSON.stringify(error));
        }
    }
    
    // generatePicklist(data){
    //     console.log('Option are '+ JSON.stringify(data))
    //     console.log('industryOptions are '+ this.industryOptions[0])
    //     return data.values.map(item=>({ label: item.label, value: item.value }))
    // }
    handleChange(event) {
        this.selectedIndustry = event.detail.value;
    }
    
    @wire(getAccounts)
    wireAccounts
    
    // {
    //     if(data)
    //     {
    //         this.data = data;
    //         console.log('data ====> '+JSON.stringify(this.data));
    //     }
    //     else if(error){
    //         console.log('Error ===> '+error);
    //     }
    // }

    increaseRowOffset() {
        this.rowOffset += 100;
    }

    createAccountHandler(event){
        const create = event.target.value;
        console.log('Create Account button clicked');
        this.openModal = true;
    }

    handleRowAction(event){
        const actionName = event.detail.action.name;
        console.log('actionName ===> '+actionName);
        const row = event.detail.row;
        console.log('row ===> '+JSON.stringify(row));
        console.log('row Id===> '+JSON.stringify(row));
        console.log('row event.detail.row ===> '+JSON.stringify(event.detail.row));
        if(actionName == 'update'){
            console.log('Inside update action name')
            this.accountData.RecordId = row.Id;
            console.log('accountData object data Id ==> '+JSON.stringify(this.accountData));
            this.handleUpdateAction(row.Id);
            this.openModal = true;
        }
        else if(actionName == 'delete'){
            console.log('Inside delte action name')
            this.handleDeleteAction(row.Id);
        }
    }
    
    handleUpdateAction(recordIdToUpdate){
        console.log('recordIdToUpdate =========> '+this.recordIdToUpdate);
        getelectedRecord({recId:recordIdToUpdate})
        .then(result => {
            this.updateData = result[0];
            console.log('updateData ===> '+JSON.stringify(this.updateData)); 
            console.log('Name ===> '+JSON.stringify(this.updateData.Name));
            console.log('Industry ===> '+JSON.stringify(this.updateData.Industry));
        })
        .catch(error=>{
            console.log('Error ====> '+error);
        })    
    }

    handleDeleteAction(recordIdToDelte){
        deleteSelectedRecord({recId:recordIdToDelte})
        .then(result=>{
            this.del = result;
            console.log('del ===> '+JSON.stringify(this.del));
            this.accountName = this.del[0].Name;
            console.log('Account Name is ===> '+this.accountName);
            const delEvent = new ShowToastEvent({
                title:'Success Message',
                message:'Account '+this.accountName+' Deleted Successfully..!',
                variant:'success',
                type:'showToastEvent'
            });
            this.dispatchEvent(delEvent);
            refreshApex(this.wireAccounts);
        })
    }

    showModel()
        {
            this.openModal = true;
        }
    closeModal()
      {
          this.openModal = false;
      }

    handleSave(){
        createAccount({name:this.accName, phone:this.accPhone, industry:this.accIndustry, annualrevenue:this.accAnnualRevenue})
        .then(result=>{
                this.del = result;
                console.log('del ===> '+JSON.stringify(this.del));
                this.accountName = this.del[0].Name;
                console.log('Account Name is ===> '+this.accountName);
            const insertEvent = new ShowToastEvent({
                title:'Success Message',
                message:'Account '+this.accountName+' Created Successfully..!',
                variant:'success',
                type:'showToastEvent'
            });
            this.dispatchEvent(insertEvent);
            refreshApex(this.wireAccounts);
        })
        this.openModal = false;
    }

    enteredName(event){
        this.accName = event.target.value;
        console.log('this.accName '+this.accName)
    }
    enteredIndustry(event){
        this.accIndustry = event.target.value;
        console.log('this.accIndustry '+this.accIndustry)
    }
    enteredPhone(event){
        this.accPhone = event.target.value;
        console.log('this.accPhone '+this.accPhone)
    }
    enteredAnnualRevenue(event){
        this.accAnnualRevenue = event.target.value;
        console.log('this.accAnnualRevenue '+this.accAnnualRevenue)
    }

    handleUpdate(){
        updateAccount({recId:this.updateData.Id, name:this.accName, phone:this.accPhone, industry:this.accIndustry, annualrevenue:this.accAnnualRevenue})
        .then(result=>{
                this.updateResult = result;
                console.log('updateResult ===> '+JSON.stringify(this.updateResult));
                const insertEvent = new ShowToastEvent({
                title:'Success Message',
                message:'Account Updated Successfully..!',
                variant:'success',
                type:'showToastEvent'
            });
            this.dispatchEvent(insertEvent);
            refreshApex(this.wireAccounts);
        })
        this.openModal = false;
    }

    updatedName(event){
        this.accName = event.target.value;
        console.log('this.accName '+this.accName)
        this.accountData.Name = event.target.value;
        console.log('accountData object data Id ==> '+JSON.stringify(this.accountData));
    }
    updatedIndustry(event){
        this.accIndustry = event.target.value;
        console.log('this.accIndustry '+this.accIndustry)
        this.accountData.Industry = event.target.value;
        console.log('accountData object data Id ==> '+JSON.stringify(this.accountData));
    }
    updatedPhone(event){
        this.accPhone = event.target.value;
        console.log('this.accPhone '+this.accPhone)
        this.accountData.Phone = event.target.value;
        console.log('accountData object data Id ==> '+JSON.stringify(this.accountData));
    }
    updatedAnnualRevenue(event){
        this.accAnnualRevenue = event.target.value;
        console.log('this.accAnnualRevenue '+this.accAnnualRevenue)
        this.accountData.AnnualRevenue = event.target.value;
        console.log('accountData object data Id ==> '+JSON.stringify(this.accountData));
    }

    handleReset(){
        this.template.querySelectorAll('lightning-input').forEach(element => {
            
              element.value = null;
             
          });
        this.template.querySelectorAll('lightning-combobox').forEach(element => {
            
            element.value = null;
           
        });   
    }

    async updateHandleSave(event){
        const updatedFields = event.detail.draftValues;

        try {
            const result = await updateAccount({data: updatedFields});   //to pause the execution of the function until a promise is resolved or rejected.
            console.log(JSON.stringify("Apex update result: "+ result));
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Accounts updated',
                    variant: 'success'
                })
            );
            refreshApex(this.wireAccounts);
            this.draftValues = [];
        } catch(error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error updating or reloading accounts',
                    message: error.body.message,
                    variant: 'error'
                })
            );
        }      
        
        
    }
}