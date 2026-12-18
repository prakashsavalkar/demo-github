import { LightningElement, wire } from 'lwc';
import getProductInfo from '@salesforce/apex/ProductController.getProductInfo';

export default class ProductDetails extends LightningElement {
    product;
    error;

    @wire(getProductInfo)
    wiredProduct({ error, data }) {
        if (data) {
            this.product = data;
            this.error = undefined;
        } else if (error) {
            console.log('Error fetching product:', error);
            this.product = undefined;
            this.error = 'Failed to load product.';
        }
    }

}