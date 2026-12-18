import { LightningElement, api,wire} from 'lwc';
import getRelatedFilesByRecordId from '@salesforce/apex/vmsAccountClass.getRelatedFilesByRecordId';
import fileDelete from '@salesforce/apex/vmsAccountClass.fileDelete';
import { NavigationMixin} from 'lightning/navigation';
import { refreshApex } from '@salesforce/apex';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';
import Name from '@salesforce/schema/Account.Name';
import Email from '@salesforce/schema/Account.Email__c';
import NoOfResources from '@salesforce/schema/Account.Number_of_Resources__c';
import Phone from '@salesforce/schema/Account.Phone__c';
import Country from '@salesforce/schema/Account.Country__c';
import State from '@salesforce/schema/Account.State__c';
import City from '@salesforce/schema/Account.City__c';
// import FirstName from '@salesforce/schema/Account.First_Name__c';
// import LastName from '@salesforce/schema/Account.Last_Name__c';
// import ContactPersonEmail from '@salesforce/schema/Account.Contact_Person_Email__c';



export default class VmsVendorRecordViewPage extends NavigationMixin (LightningElement) {
    objectApiName= ACCOUNT_OBJECT;
    @api recordId;
    deletedFilerecordId;
    filesList = [];
    responseByApex;
    downloadFile;
    wireRefreshPage;
    wiredRecords;
    

    //file data
    accountFields = [Name, Email,Phone, Country, State, City, NoOfResources];

    // accountFields2 = [Phone, Website, Country, State, City, FirstName, LastName,ContactPersonEmail ];


    @wire(getRelatedFilesByRecordId,{recordId:'$recordId'})
    wiredResult({data, error}){ 
        if(data){ 
            console.log("View data" + data)
            this.filesList = Object.keys(data).map(item=>({"label":data[item],
             "value": item,
             "url":`/sfc/servlet.shepherd/document/download/${item}`
            }))
            console.log(this.filesList)
        }
        if(error){ 
            console.log(error)
        }
        return refreshApex(this.wiredRecords)
    }
    previewHandler(event){
        console.log(event.target.dataset.id)
        this[NavigationMixin.Navigate]({ 
            type:'standard__namedPage',
            attributes:{ 
                pageName:'filePreview'
            },
            state:{ 
                selectedRecordId: event.target.dataset.id
            }
        })
    }

    handleToggle(event){
        this.activeSectionMessage =
        'Open section name:  ' + event.detail.openSections;
    }

        // delete file & attachment functionality
        handleDeletefile(event){
            this.deletedFilerecordId =event.target.dataset.id
            console.log ('check deleted fileRecords>>>>>'+this.deletedFilerecordId);
        fileDelete({delId : this.deletedFilerecordId})
            .then(result=>{
                console.log('File deleted',result)
                // showSuccessToast()
                const evt = new ShowToastEvent({
                    title: 'Success',
                    message: 'File deleted sucessfully'+this.deletedFilerecordId,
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

previewHandler(event){
    console.log(event.target.dataset.id)
    this[NavigationMixin.Navigate]({ 
        type:'standard__namedPage',
        attributes:{ 
            pageName:'filePreview'
        },
        state:{ 
            selectedRecordId: event.target.dataset.id
        }
    })
}

handleUploadFinished(event){
    return refreshApex(this.wireRefreshPage)
   }

        handleAccordion(event) {

          this.activeSectionMessage =
              'Open section name:  ' + event.detail.openSections;

        }
connectedcallback(event){
        this.showVenodrRecordDetail = event.target.value;
        var Definition ={
         componentDef: 'c:contactDetails',
         attributes:{
             recordId: this.showVenodrRecordDetail
         }
        }
    }

    handleClickNavigate(event)  
    {
        console.log(event.target.dataset.id)
        this[NavigationMixin.Navigate]({ 
            type:'standard__namedPage',
            attributes:{ 
                pageName:'c:vmsVendorRecordpage'
            },
            state:{ 
                selectedRecordId: event.target.dataset.id
            }
        })
    }

    handleClick1(){
        this[NavigationMixin.Navigate]({
            type:'standard__objectPage',
            attributes:{
                objectApiName:'Contact',
                actionName:'new'
            }
         })
    }

}