import { LightningElement, track } from 'lwc';
import updateMyProfile from '@salesforce/apex/MyProfileController.updateMyProfile';

export default class MyProfileForm extends LightningElement {
    @track selectedEducation = [];
    educationOptions = [
        { label: 'SSC', value: 'SSC' },
        { label: '12th', value: '12th' },
        { label: 'HSC', value: 'HSC' },
        { label: 'Diploma', value: 'Diploma' },
        { label: 'BE', value: 'BE' },
        { label: 'Pharmacy', value: 'Pharmacy' }
    ];

    handleSave() {
        // Call Apex method to update the My_Profile__c record
        updateMyProfile({ educationValues: this.selectedEducation })
            .then(result => { 
                // Handle success
                console.log('Record updated successfully:', result);
            })
            .catch(error => {
                // Handle error
                console.error('Error updating record:', error);
            });
    }
}