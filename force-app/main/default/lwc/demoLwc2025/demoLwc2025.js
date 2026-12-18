import { LightningElement, wire, api } from 'lwc';
import getOppLineItems from '@salesforce/apex/DemoLWCrecent.getOppLineItems';

const COLUMNS = [
    { label: 'Name', fieldName: 'Name', type: 'text' },
    { label: 'TotalPrice', fieldName: 'TotalPrice', type: 'currency' },
    { label: 'ProductCode', fieldName: 'ProductCode', type: 'text' },
    { label: 'Product2Id', fieldName: 'Product2Id', type: 'text' },
    { label: 'OpportunityId', fieldName: 'OpportunityId', type: 'text' },
    { label: 'Opportunity Name', fieldName: 'OpportunityName', type: 'text' },
    { label: 'Product Name', fieldName: 'ProductName', type: 'text' },
    { label: 'Account Name', fieldName: 'AccountName', type: 'text' }
];

export default class DemoLwc2025 extends LightningElement {
    connectedCallback() {
        console.log('DemoLwc2025 in.......');
    }

    columns = COLUMNS;
    oppLineItems = [];


    @wire(getOppLineItems)
    wireOppLineItems({ data, error }) {
        if (data) {
            // Flatten the data here
            this.oppLineItems = data.map(item => {
                return {
                    ...item, // Copy all existing properties
                    OpportunityName: item.Opportunity ? item.Opportunity.Name : '', // Add the flattened field
                    ProductName: item.Product2 ? item.Product2.Name : '', // Add the flattened field
                    AccountName: item.Opportunity.AccountId ? item.Opportunity.Account.Name : '' // Add the flattened field
                };
            });
            console.log('oppLineItems   :',JSON.stringify(data));
            console.log('this.oppLineItems ==>',this.oppLineItems);
        }
        else if (error) {
            this.error = error;
            this.oppLineItems = undefined;
        }
    }
}