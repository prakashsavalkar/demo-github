import { LightningElement, wire} from 'lwc';
import insertRecord from '@salesforce/apex/feInsertRecord.insertRecord';
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import ACCOUNT_OBJECT from '@salesforce/schema/Account'
import { getPicklistValuesByRecordType, getObjectInfo } from 'lightning/uiObjectInfoApi';

export default class Feinsertrecord extends LightningElement {

    name;
    phone;
    rating;
    insertRecords;
    ratingOptions;
    selectedRating;
    
    handleName(event){
        this.name = event.target.value;
    }

    handlePhone(event){
        this.phone = event.target.value;
    }

    handleRating(event){
        this.rating = event.target.value;
    }

    @wire(getObjectInfo, {objectApiName:ACCOUNT_OBJECT})
    objectInfo

    @wire(getPicklistValuesByRecordType, {objectApiName:ACCOUNT_OBJECT, recordTypeId:'$objectInfo.data.defaultRecordTypeId'})
    picklistHandler({data, error}){
        if(data){
            console.log(data)
            this.ratingOptions = this.generatePickList(data.picklistFieldValues.Rating);
        }
        if(error){
            console.error(error)
        }
    }

    generatePickList(data){
        return data.values.map(item=>({"label":item.label, "value":item.value}))
    }

    handleChange(event){
        console.log(event.target.name +'==>' +event.target.value)
        this.selectedRating = event.target.value
        }

    handleSubmit(){
    insertRecord({name:this.name, rating:this.rating, phone:this.phone,})
    .then(result=>{
        this.insertRecords = result;
        console.log('insertRecords ==> '+JSON.stringify(result));
        console.log('this.insertRecords ==> '+JSON.stringify(this.insertRecords));
        
        this.dispatchEvent(new ShowToastEvent({
            message: 'Account inserted successfully..!',
            variant: 'success',
            title: 'success'
        }))
        
    })
    .catch(error=>{
        console.log('Error while Inserting Records ==> '+JSON.stringify(error));
        if(this.name == null){
            this.dispatchEvent(new ShowToastEvent({
                message: 'Name is Blank..! Please enter the Name',
                variant: 'Error',
                title: 'Error'
            }))    
        }
        else{
        this.dispatchEvent(new ShowToastEvent({
            message:'Error While Inserting the Account..!',
            variant:'Error',
            title:'Error'
        }))
    }
    })
    }
}