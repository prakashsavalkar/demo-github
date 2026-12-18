import { LightningElement } from 'lwc';
import { NavigationMixin} from 'lightning/navigation'
export default class NavigateToAura extends NavigationMixin(LightningElement) {

    navigatetoAura(){
        this[NavigationMixin.Navigate]({
            type:'standard__component',
            attributes:{
                componentName:'c__AuraNavigation'
            },
            state:{
                'c__id':'8983531705'
            }
        })
    }
}