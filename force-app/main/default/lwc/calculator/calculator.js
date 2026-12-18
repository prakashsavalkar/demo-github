import { LightningElement, track } from 'lwc';

export default class Calculator extends LightningElement {
    @track number1;
    @track number2;
    @track result;
    @track booleanSum=false;
    @track booleanSubtract=false;
    @track booleanMult=false;
    @track booleanDiv=false;
    @track showSpinner=false;
    
    onInp1CHangeHandler(event){
         this.number1 = event.target.value;
         console.log(this.number1);
    }
    onInp2CHangeHandler(event){
        this.number2 = event.target.value;
    }
    handleSumClick(event){
        this.booleanSum=true;
        this.booleanSubtract=false;
        this.booleanMult=false;
        this.booleanDiv=false;
        this.result = Number(this.number1) + Number(this.number2);
        this.showSpinner=false;
    }
    handleSubClick(event){
        this.booleanSum=false;
        this.booleanSubtract=true;
        this.booleanMult=false;
        this.booleanDiv=false;
        this.result = Number(this.number1) - Number(this.number2);
        this.showSpinner=false;
    }
    handleMulClick(event){
        this.booleanSum=false
        this.booleanSubtract=false;
        this.booleanMult=true;
        this.booleanDiv=false;
        this.result = Number(this.number1) * Number(this.number2);
        this.showSpinner=false;
    }
    handleDivClick(event){
        this.booleanSum=false;
        this.booleanSubtract=false;
        this.booleanMult=false;
        this.booleanDiv=true;
        this.result = Number(this.number1) / Number(this.number2);
        this.showSpinner=false;
    }
}