import { LightningElement, api } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class OpportunityStageUpdater extends LightningElement {
    @api recordId;

    handleSuccess() {
        this.dispatchEvent(new ShowToastEvent({
            title: 'Success',
            message: 'Stage updated successfully',
            variant: 'success'
        }));

        // notify parent
        this.dispatchEvent(new CustomEvent('stageupdated'));
    }
}