import { LightningElement, api } from 'lwc';
export default class AccountIdLogger extends LightningElement {
    @api recordId; // We will pass the AccountId from Apex or the button
    
    connectedCallback() {
        if (this.recordId) {
            console.log('Account ID from Apex:', this.accountId);
        } else {
            console.log('No Account ID passed!');
        }
    }
}