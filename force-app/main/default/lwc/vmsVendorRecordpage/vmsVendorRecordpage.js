import { LightningElement, wire,track,api } from 'lwc';
import  getvmsAccountList  from '@salesforce/apex/vmsAccountClass.getvmsAccountList';
import  DelVendor from '@salesforce/apex/vmsAccountClass.DelVendor';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import { NavigationMixin} from 'lightning/navigation' ;
import searchRecordForVendor from '@salesforce/apex/vmsAccountClass.searchRecordForVendor';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { refreshApex } from '@salesforce/apex';


export default class VmsVendorRecordpage extends NavigationMixin (LightningElement) {
//@track vendor=[];
@api keyword ='';
@track Accounts=[];
@api recordId;
deletedrecordId;
showVenodrRecordDetail;
wiredRecords;
deletedrecordId;
wireRefreshPage;



@wire(getvmsAccountList, {objectApiName:ACCOUNT_OBJECT})
vendorHandler(value){
    this.wireRefreshPage = value;
    const {data,error} = value;
    if(data){
    console.log('vendor Records>>>>'+JSON.stringify(data));
    this.Accounts = data;
}
         if(error){
         console.error(error)
    }
    }


//search function
handleSearch(event){
    this.keyword = event.target.value;
    console.log('key====' +this.keyword);

    searchRecordForVendor({searchKey: this.keyword})
    .then(response=>{
        this.Accounts = response;
    })
    .catch(error=>{
    console.error(error)
    })

}

 handleClick(){
   // return refreshApex(this.wireRefreshPage)

        this[NavigationMixin.Navigate]({
        type:'standard__objectPage',
        attributes:{
            objectApiName:'Account',
            actionName:'new'
           
        },
        state:{
            recordTypeId:'012N0000003SvcxIAC' 
        }
        
        
        })
    return refreshApex(this.wiredRecords)

    }

    handleView(event){
       this.showVenodrRecordDetail = event.target.value;
       console.log('event===='+JSON.stringify(this.showVenodrRecordDetail));
       var Definition ={
        componentDef: 'c:vendorRecordViewPage',
        attributes:{
            recordId: this.showVenodrRecordDetail
        }
       } 

       this[NavigationMixin.Navigate]({
        type:'standard__webPage',
        attributes:{
           url:'/one/one.app#'+btoa(JSON.stringify(Definition))
        }
    })
    }

    handleEdit(event){
    this.recordId=event.target.value;
    this[NavigationMixin.Navigate]({
    type:'standard__recordPage',
    attributes:{
        recordId:this.recordId,
        objectApiName:'Account',
        actionName:'edit'
    }
    })
    return refreshApex(this.wiredRecords)

}
handleDelete(event){
    this.deletedrecordId = event.target.value;
    console.log ('check deleted records>>>>>'+this.deletedrecordId);
    DelVendor({delId : this.deletedrecordId})
    .then(result=>{
        console.log('record deleted',result)
        // showSuccessToast()
        const evt = new ShowToastEvent({
            title: 'Success',
            message: 'Record deleted sucessfully'+this.deletedrecordId,
            variant: 'success',
            mode: 'dismissable'
        });
        this.dispatchEvent(evt);
        return refreshApex(this.wireRefreshPage)
    })
    .catch(error=>{
        console.error('error',error);
        const evt = new ShowToastEvent({
            title: 'Error deleting records',
            message: error.message,
            variant: 'error',
            mode: 'dismissable'
        });
        this.dispatchEvent(evt);
    })
 }


 
}