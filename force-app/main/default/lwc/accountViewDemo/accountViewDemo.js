import { LightningElement, wire } from 'lwc';
import { getListUi } from 'lightning/uiListApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account'


export default class GetListUi extends LightningElement {

    account = []
    pageToken = null
    nextPageToken = null
    previousPageToken = null
    @wire(getListUi, {objectApiName:ACCOUNT_OBJECT, 
                    listViewApiName:'AllAccounts', 
                    pageSize:5, 
                    pageToken:'$pageToken'})
    listViewHandler({data, error}){
        if(data){
            console.log("data is "+data)
            this.account = data.records.records
            this.nextPageToken = data.records.nextPageToken
            this.previousPageToken = data.records.previousPageToken
        }   
        if(error){
            console.error(error)
        }
    }
    handlePreviousPage(event){
        console.log(event)
        this.pageToken = this.previousPageToken
    }
    handleNextPage(event){
        this.pageToken = this.nextPageToken
    }
}