import { LightningElement, api } from 'lwc';

export default class SetterDemoChild extends LightningElement {
//    @api detail
userDetails
@api
get detail(){
    return this.userDetails

}
set detail(data){
    let newtitle = "SFDC Admin Intern"
    this.userDetails = {...data, title:newtitle, "location":"Pune"}
}
}