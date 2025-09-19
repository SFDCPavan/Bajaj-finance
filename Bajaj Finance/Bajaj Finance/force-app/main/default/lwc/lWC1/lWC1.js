import { LightningElement } from 'lwc';

export default class lWC1 extends LightningElement {
    selectItem() {
        const selectedItemEvent = new CustomEvent('itemselected', {
            detail: 'Item 1'
        });
        this.dispatchEvent(selectedItemEvent);
    }
}