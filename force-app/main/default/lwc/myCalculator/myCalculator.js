import { LightningElement, track, api} from 'lwc';

export default class MyCalculator extends LightningElement {
    @track number1;
    @track number2;
    @track result;
    @track booleanSum=false;
    @track booleanSub=false;
    @track booleanMul=false;
    @track booleanDiv=false;
    @track showSpinner=false;
    @api recordId;
   onInp1CHangeHandler(event){
    this.number1=event.target.value;
 }

 onInp2CHangeHandler(event){
    this.number2= event.target.value; 
 }
 handleSumClick(event){
    this.booleanSum=true;
    this.booleanSub=false;
    this.booleanMul=false;
    this.booleanDiv=false;
    this.result=Number(this.number1) +  Number(this.number2);
    this.showSpinner=false;
    console.log('this.recordId ======> '+this.recordId);
  }
  handleSubClick(event){
    this.booleanSum=false;
    this.booleanSub=true;
    this.booleanMul=false;
    this.booleanDiv=false;
    this.result=Number(this.number1) -  Number(this.number2);
    this.showSpinner=false;
  }
  handleMulClick(event){
    this.booleanSum=false;
    this.booleanSub=false;
    this.booleanMul=true;
    this.booleanDiv=false;
    this.result=Number(this.number1) *  Number(this.number2);
    this.showSpinner=false;
    }
    handleDivClick(event){
    this.booleanSum=false;
    this.booleanSub=false;
    this.booleanMul=false;
    this.booleanDiv=true;
    this.result=Number(this.number1) /  Number(this.number2);
    this.showSpinner=false;
    }
}