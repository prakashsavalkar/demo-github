import { LightningElement, wire } from 'lwc';
import getAccountList from '@salesforce/apex/AccountControllerDemo.getAccountList'

export default class ApexWireDemo extends LightningElement {
    accountList
    @wire(getAccountList)
    accounts
    @wire(getAccountList)
    accountHandler({data, error}){  
        if(data){
            console.log(data)
            this.accountList = data.map(item=>{
                let newType = item.Type === 'Channel Partner / Reseller'? 'Channel':
                item.Type === ''? 'Direct':'--------'
                return {...item, newType}
            })
        }
        if(error){
            console.error(error)
        }
    }
}