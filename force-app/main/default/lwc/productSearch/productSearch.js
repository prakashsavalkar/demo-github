import { LightningElement, track, wire } from 'lwc';
import IMAGES from "@salesforce/resourceUrl/phoneimg";
import { getRecord, getFieldValue } from "lightning/uiRecordApi";
import ImageName_FIELD from "@salesforce/schema/Custom_Product__c.Product_Image_Name__c";
import getCustomProduct from "@salesforce/apex/customProductApp.getCustomProduct";
import getCustomProductAll from "@salesforce/apex/customProductApp.getCustomProductAll";

const fields = [ImageName_FIELD];

export default class ProductSearch extends LightningElement {
searchKey;
@track custProd;
prodimage;
allprodimage;
@track collateData = [];
img =IMAGES;
    imgId = 'iphone 13';
    searchProduct(event){
        this.searchKey = event.target.value;
        getCustomProduct({schkey : this.searchKey})
        .then(result=>{
           this.custProd = result;
           console.log('this.custProd ==> '+JSON.stringify(this.custProd));
           console.log('this.custProd Name ==> '+this.custProd[0].Name);
           this.prodimage = IMAGES + '/phoneimage/' + this.custProd[0].Product_Image_Name__c + '.jpg';
           console.log('this.prodimage ===> '+this.prodimage);

           for(let i = 0; i < this.custProd.length; i++){
             
           }
        })
        .catch(error=>{
            console.log('Error ==> '+error);
        })
    }
    
    @wire(getCustomProductAll)
    loadFields({error, data}){
        if(error){
        }else if(data){
            this.allprodimage  = data[0];
            console.log('Wire this.prodimage 42 :::::::::::>  '+this.allprodimage);
            //console.log('Wire this.prodimage 43 :::::::::::>  '+this.allprodimage[0].Product_Image_Name__c);
           // this.prodimage = IMAGES + '/phoneimage/' + this.allprodimage[0].Product_Image_Name__c + '.jpg';
        }
    }

    
}