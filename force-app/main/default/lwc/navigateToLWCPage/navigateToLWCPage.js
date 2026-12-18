import { LightningElement } from 'lwc';
import {NavigationMixin} from 'lightning/navigation'
export default class NavigateToLWCPage extends NavigationMixin(LightningElement) {

    navigateToLWCPage(){
        var defination={
            componentDef:'c:navigateTolwc',
            attributes:{
                recordId:'6543215487321'
            }
        }
        this[NavigationMixin.Navigate]({
            type:'standard__webPage',
            attributes:{
                url:'one/one.app#'+btoa(JSON.stringify(defination))
            }
        })
    }
}