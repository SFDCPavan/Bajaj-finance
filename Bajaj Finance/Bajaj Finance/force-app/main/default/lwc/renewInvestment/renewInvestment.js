import { LightningElement, track, api } from 'lwc';
import saveDataFromLWC from '@salesforce/apex/RenewInvestmentHandler.saveDataFromLWC';
import { CloseActionScreenEvent } from 'lightning/actions';
import { getRecord, getRecordNotifyChange } from 'lightning/uiRecordApi';

export default class RenewInvestment extends LightningElement {

    @track terms = '';
    @track interestRate = '';
    @track frequency = '';
    @track firstInstallmentDate = '';
    @api recordId;

    // Options for the frequency dropdown
    frequencyOptions = [
        { label: 'Quarterly', value: 'Quarterly' },
        { label: 'Annually', value: 'Annually' }
    ];

    selectedValue = '';

    handlePicklistChange(event) {
        this.selectedValue = event.detail.value;
    }

    // Handle input changes for all fields
    handleInputChange(event) {
        const fieldName = event.target.name;
        this[fieldName] = event.target.value;
    }

    // Handle Save button click
    handleSave() {
        // Validate the inputs (if required)
        if (!this.terms || !this.interestRate || !this.frequency || !this.firstInstallmentDate) {
            return alert('Please fill out all fields before saving.');
        }

        // Prepare the data to send to the Apex method
        const payload = {
            terms: this.terms,
            interestRate: this.interestRate,
            frequency: this.frequency,
            firstInstallmentDate: this.firstInstallmentDate,
            recordId: this.recordId
        };

        console.log('Payload:', JSON.stringify(payload));

        // Call the Apex method and pass the payload
        saveDataFromLWC({ data: payload })
            .then((result) => {
                // Handle success response
                console.log('Save successful:', result);
                alert('Are you sure you want to renew the investment?');
                this.dispatchEvent(new CloseActionScreenEvent());
            })
            .catch((error) => {
                // Handle error response
                console.error('Error saving data:', error);
                alert('Error saving data. Please try again.');
            });
    }


    closeAction() {
    this.dispatchEvent(new CloseActionScreenEvent());
    }
}