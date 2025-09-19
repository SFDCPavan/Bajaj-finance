import { LightningElement, api, wire } from 'lwc';
import getProducts from '@salesforce/apex/OpportunityProductController.getProducts';

export default class OpportunityProducts extends LightningElement {
    @api recordId;
    
    @wire(getProducts, { opportunityId: '$recordId' })
    products;
}