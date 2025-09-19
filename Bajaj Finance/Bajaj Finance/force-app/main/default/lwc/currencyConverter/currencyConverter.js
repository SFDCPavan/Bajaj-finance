import { LightningElement, api } from 'lwc';

export default class CurrencyConverter extends LightningElement {
    @api amount;
    convertedAmount;

    connectedCallback() {
        this.convertCurrency();
    }

    async convertCurrency() {
        try {
            const response = await fetch('https://api.exchangerate-api.com/v4/latest/INR');
            const data = await response.json();
            const rate = data.rates.USD;
            this.convertedAmount = (this.amount * rate).toFixed(2);
        } catch (error) {
            console.error('Currency conversion failed:', error);
        }
    }
}