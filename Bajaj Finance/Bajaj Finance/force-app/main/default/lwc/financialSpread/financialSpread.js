import { LightningElement, wire } from 'lwc';
import getAccounts from '@salesforce/apex/TableDataController.getAccounts';

export default class FinancialSpread extends LightningElement {
    accounts;
    fieldNames = ['FirstName', 'LastName', 'Email']; 
    @wire(getAccounts)
    wiredAccounts({ error, data }) {
        if (data) {
            this.accounts = data;
        } else if (error) {
            console.error(error);
        }
    }
}