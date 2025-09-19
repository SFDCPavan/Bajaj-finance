import { LightningElement } from 'lwc';
import myImageResource from '@salesforce/resourceUrl/Ascendus_Logo';
export default class X50orMoreTargetPopulation extends LightningElement {

    value = [];
 
    get options() {
        return [
            { label: 'Women', value: 'Women' },
            { label: 'Born outside the US', value: 'Born outside the US' },
            { label: 'Veteran', value: 'Veteran' },
            { label: 'LGBTQ-Identifying', value: 'LGBTQ-Identifying' },
            { label: 'MWBE/MBE certified', value: 'MWBE/MBE certified' },
            { label: 'Hispanic/Latino/Latinx', value: 'Hispanic/Latino/Latinx' },
            { label: 'Black/African American', value: 'Black/African American' },
            { label: 'Brazilian', value: 'Brazilian' },
            { label: 'Asian', value: 'Asian' },
            { label: 'American Indian or Alaska Native', value: 'American Indian or Alaska Native' },
            { label: 'Middle Eastern or North African', value: 'Middle Eastern or North African' },
            { label: 'None', value: 'None' },
        ];
    }

    


    get selectedValues() {
        return this.value.join(',');
    }

    handleChange(e) {
        this.value = e.detail.value;
    }
}