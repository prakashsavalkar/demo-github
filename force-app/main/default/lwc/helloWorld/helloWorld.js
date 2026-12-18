import { LightningElement, track } from 'lwc';

export default class HelloWorld extends LightningElement {
    fullname = "Prakash Savalkar"
    title = "Admin"
    changehandler(event){
        this.title = event.target.value
    }
    namehandler(event){
        this.fullname = event.target.value
    }
    @track address={
        pincode : 411014,
        country : "India",  
        city    : "Pune"
        }
    cityhandler(event){
        this.address.city = event.target.value
    }
    user = ["Tom","Dick","Harry"]
    get firstUser(){
        return this.user[0]
    }
    num1 = 5
    num2 = 15
    get multiplication(){
        return this.num1 * this.num2
    }
    }