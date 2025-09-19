import { LightningElement, api, wire } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';
import STAGENAME_FIELD from '@salesforce/schema/Opportunity.StageName';
import AMOUNT_FIELD from '@salesforce/schema/Opportunity.Amount';

const fields = [STAGENAME_FIELD, AMOUNT_FIELD];

export default class OpportunityManager extends LightningElement {
    @api recordId;
    opportunityAmount;

    @wire(getRecord, { recordId: '$recordId', fields })
    wiredRecord({ data }) {
        if (data) {
            this.opportunityAmount = data.fields.Amount.value;
        }
    }

    handleStageUpdated() {
        // refresh logic or show toast
        console.log('Stage updated by child component!');
    }
}