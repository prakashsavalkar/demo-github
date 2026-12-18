// https://developer.salesforce.com/docs/component-library/bundle/lightning-platform-resource-loader/documentation
import { LightningElement } from 'lwc';
import ANIMATE from '@salesforce/resourceUrl/animate'
import { loadStyle } from 'lightning/platformResourceLoader'

export default class ThirdPartyCss extends LightningElement {

    isLibLoaded = false
    renderedCallback(){
        if(this.isLibLoaded){
            return
        }
        else{
            Promise.all([
                loadStyle(this, ANIMATE+'/animate/animate.min.css')
            ]).then(()=>{
                //success
            }).catch(error=>{
                console.error(error)
            })
            this.isLibLoaded = true
        }
    }
}

// This is the best exmaple for promise.all where were are calling 2 
//     currentDate=''
//     isLibLoaded = false
//     renderedCallback(){
//         if(this.isLibLoaded){
//             return
//         }
//         else{
//             Promise.all([
//                 loadScript(this, MOMENT+'/moment/moment.min.js'),
//                 loadStyle(this, ANIMATE+'/animate/animate.min.css')
//             ]).then(()=>{
//                 this.setDateOnScreen()
//             }).catch(error=>{
//                 console.error(error)
//             })
//             this.isLibLoaded = true
//         }
//     }
//     setDateOnScreen(){
//      this.currentDate = moment().format('LLLL')   
//     }
// }