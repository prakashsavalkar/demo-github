import { LightningElement, wire } from 'lwc';
import { getListUi } from 'lightning/uiListApi';
import CONTACT_OBJECT from '@salesforce/schema/Contact'


export default class GetListUi extends LightningElement {

    contact = []
    pageToken = null
    nextPageToken = null
    previousPageToken = null
    @wire(getListUi, {objectApiName:CONTACT_OBJECT, 
                    listViewApiName:'AllContacts', 
                    pageSize:5, 
                    pageToken:'$pageToken'})
    listViewHandler({data, error}){
        if(data){
            console.log(data)
            this.contact = data.records.records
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