import { LightningElement } from 'lwc';
import LightningAlert from "lightning/alert";

export default class Demobacticks extends LightningElement {
    value = 'None';
    get options(){
        return [
            {label:'New', value:'new'},
            {label:'In-Progress', value:'inprogress'},
            {label:'Finished', value:'finished'}            
        ];
    }
    handleChange(event){
        this.value = event.target.value;
        console.log('Selected value is :::::> '+this.value);
    }
    handleClick(){
        // let msg = `Sample Alert Message1
        //             Sample Alert Message2
        //             Sample Alert Message3`;
        // LightningAlert.open({
        //     message: msg,
        //     theme: "error",
        //     label: "Alert Header"
        //   }).then(() => {
        //     console.log("###Alert Closed");
        //   });

          
        //   alert(`Sample Alert Message1
        //   Sample Alert Message2
        //   Sample Alert Message3`);

        LightningAlert.open({
            message: "Sample Alert Message1Sample Alert Message2",
            theme: "error",
            label: "Alert Header"
        }).then(() => {
            console.log("###Alert Closed");
        }).catch((error) => {
            console.error("###Error displaying alert: ", error);
        });
    }

    
}