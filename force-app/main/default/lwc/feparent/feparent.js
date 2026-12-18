import { LightningElement , track} from 'lwc';




export default class Feparent extends LightningElement {

    parentMsg;
    childMsg;
    dataformChild;

    parentMessage(event){
        this.parentMsg = event.target.value;
        console.log('Parent Entered Msg ==> '+this.parentMsg);
    }

    handleCustomEvent(event){
        this.childMsg = event.detail;
        console.log('Msg from Child ==> '+this.childMsg);
    }

    handleSubmit(){
        console.log('Submit button clicked');
        this.template.querySelector('c-fechild').childComponentMethod();
    }

    handlesubmitdatafromchild(event){
        this.dataformChild = event.detail;
        console.log('Data from Child ==> '+this.dataformChild);
    }
}