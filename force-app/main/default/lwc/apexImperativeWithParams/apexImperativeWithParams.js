import { LightningElement } from 'lwc';
import findAccounts from '@salesforce/apex/AccountControllerDemo.findAccounts'

export default class ApexImperativeWithParams extends LightningElement {
    searchKey=''
    accounts
    timer
    searchhandler(event){
        window.clearTimeout(this.timer)
        this.searchKey = event.target.value 
        this.timer=setTimeout(()=>{
            this.callApex()
        }, 2000)      
    }
    callApex(){
        findAccounts({searchKey:this.searchKey})
        .then((result)=>{
            this.accounts = result   
        }).catch((error)=>{
           console.error(error) 
        })
    }
}
// Code without Debouncing
// searchhandler(event){
//     this.searchKey = event.target.value 
//     findAccounts({searchKey:this.searchKey})
//     .then((result)=>{
//         this.accounts = result   
//     }).catch((error)=>{
//        console.error(error) 
//     })     
// }