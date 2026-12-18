import { LightningElement, track } from 'lwc';
import geoAPIFIlwc from '@salesforce/apex/geoAPIFIlwc.getAddressFromGeoAPI';
import ACCOUNTOBJ from '@salesforce/schema/Account';

const displayInfo = {
    additionalFields: ['Rating']
}

export default class GeoAPIfi extends LightningElement {

    searchData = '';
    apiData = '';
    Account = ACCOUNTOBJ;
    selected;
    selectedAddress;
    @track address = {
        street: "",
        city: "",
        state: "",
        zip: "",
        country: ""
    }
    @track addr=[];
    
    keyHandler(event){
    this.searchData = event.target.value;
    console.log('Entered Address Details ==> '+this.searchData);
    
        geoAPIFIlwc({srchKey : this.searchData})
        .then(result => {
            this.apiData = result;
            console.log('Apex Data Success 1 ===> '+JSON.stringify(this.apiData)); 
            console.log('Apex Data Success 1 ===> '+this.apiData); 
        })
            .catch(error => {
             console.log('Apex Data Error 1 ===> '+JSON.stringify(error));   
             console.log('Apex Data Error 2 ===> '+error);
            })
        
    }

    handleAddressSelection(event){
        event.preventDefault();
        this.selectedAddress = event.target.innerText;
        console.log('this.selectedAddress JSON.stringify ===> '+JSON.stringify(this.selectedAddress));
        console.log('this.selectedAddress  ===> '+this.selectedAddress);
        
        this.addr = this.selectedAddress.split(",");
        console.log('addr outside'+this.addr);
        console.log('addr type of >>>>>>>>> '+typeof(this.addr));
        this.address.street = this.addr[0];
        this.address.city = this.addr[1];
        this.address.zip = this.addr[2];
        this.address.state = this.addr[3];
        this.address.country = this.addr[4];
        

        // for(let i=0; i<addr.length; i++ ){
        //     this.address.street = addr[i];
        //     console.log('addr indide for loop '+addr[i]);
        // }
        
    }

    

    handleChange(event){
        this.selected = event.target.value;
        console.log('Selected Account Details 1 ==> '+this.selected);
        console.log('Selected Account Details 2 ==> '+JSON.stringify(this.selected));
    }

    }


    /*const myArray = this.selectedAddress.split(',');
        console.log('myArray ::::::::::::> '+myArray);
        for(let i=0; i<=myArray.length; i++){
            this.address.push = myArray[i];
        }*/