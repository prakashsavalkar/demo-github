import { LightningElement, api, wire } from 'lwc';
import getOLIRecords from '@salesforce/apex/createQuoteAutomation.getOLIRecords'

const columns = [
    { label: 'Product', fieldName: 'Product2Id' },
    { label: 'Quantity', fieldName: 'Quantity', type: 'number' },
    { label: 'List Price', fieldName: 'ListPrice', type: 'currency' },
    { label: 'Product Description', fieldName: 'Description' },
    ];

export default class CreateQuote extends LightningElement {

@api recordId;
error;
olirecords =[];
columns = columns;

    @wire(getOLIRecords,{recid : '$recordId'})
    wireQLI({error, data}){
        if(data){
            this.olirecords = data;
            this.error = undefined;
            console.log('this.olirecords :::::::::> '+JSON.stringify(this.olirecords));
        }
        else if(error)
        {
        console.log('Error :::::::> '+JSON.stringify(error)); 
        }
    }

    getSelectedRec(){
        var selectedRecords =  this.template.querySelector("lightning-datatable").getSelectedRows();
      if(selectedRecords.length > 0){
          console.log('selectedRecords are ', selectedRecords);
 
          let ids = '';
          selectedRecords.forEach(currentItem => {
              ids = ids + ',' + currentItem.Id;
          });
          this.selectedIds = ids.replace(/^,/, '');
          this.lstSelectedRecords = selectedRecords;
          //alert(this.selectedIds);
          console.log();
      }  
    }

}