import { LightningElement } from 'lwc';
import LightningAlert from "lightning/alert";

export default class Pip_DisconnectedCallBack_Child extends LightningElement {

    disconnectedCallback(){
        console.log('Inside DisconnectedCallBack')
        LightningAlert.open({
              message: "Sample Alert Message",
              theme: "error",
              label: "Alert Header"
            }).then(() => {
              console.log("###Alert Closed");
            });
          
        }
}