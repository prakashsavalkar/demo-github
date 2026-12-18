import { LightningElement } from 'lwc';

export default class Pip_ErrorCallBack extends LightningElement {

        errorCallback(error, stack){
            console.log('Error ===> '+error)
            console.log('Stack ===> '+stack)
            // throw error;
        }
}