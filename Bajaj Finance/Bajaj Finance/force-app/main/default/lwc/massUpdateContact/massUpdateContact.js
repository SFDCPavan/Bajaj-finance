import { LightningElement, api, wire } from 'lwc';
import getRelatedContacts from '@salesforce/apex/MassUpdateContactController.getRelatedContacts';
import updateContacts from '@salesforce/apex/MassUpdateContactController.updateContacts';

export default class MassUpdateContact extends LightningElement {
    @api recordId; // Account Id
    isModalOpen = false;
    contacts = [];

    // Open Modal to display related contacts
    openModal() {
        this.isModalOpen = true;
        this.fetchRelatedContacts();
    }

    // Close Modal
    closeModal() {
        this.isModalOpen = false;
    }

    // Fetch related contacts from Apex
    fetchRelatedContacts() {
        getRelatedContacts({ accountId: this.recordId })
            .then(result => {
                this.contacts = result;
            })
            .catch(error => {
                console.error("Error fetching related contacts:", error);
            });
    }

    // Handle changes to contact fields
    handleFieldChange(event) {
        const fieldName = event.target.dataset.field;
        const contactId = event.target.dataset.id;
        const fieldValue = event.target.value;

        // Find the contact in the list and update the field value
        const contact = this.contacts.find(contact => contact.Id === contactId);
        if (contact) {
            contact[fieldName] = fieldValue;
        }
    }

    // Handle save button click
    handleSave() {
        updateContacts({ contacts: this.contacts })
            .then(() => {
                this.closeModal();
                // Optionally show a success message or refresh data
                console.log("Contacts updated successfully!");
            })
            .catch(error => {
                console.error("Error saving contacts:", error);
            });
    }
}