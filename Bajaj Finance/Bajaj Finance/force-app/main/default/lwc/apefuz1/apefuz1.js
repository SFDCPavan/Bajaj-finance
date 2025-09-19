import { LightningElement, track } from 'lwc';
export default class Apefuz1 extends LightningElement {

    @track name = '';
    @track email = '';
    @track message = 'Hover over the box to see the effect!';
    @track boxColor = 'lightgray';
    @track typedText = '';


    handleNameChange(event) {
        this.name = event.target.value;
    }

    handleEmailChange(event) {
        this.email = event.target.value;
    }

    handleMouseOver() {
        this.message = 'Mouse is over the box!';
        this.boxColor = 'lightblue';
    }

    handleMouseOut() {
        this.message = 'Hover over the box to see the effect!';
        this.boxColor = 'lightgray';
    }


    handleKeyDown(event) {
        // Capture the value of the input field
        this.typedText = event.target.value;

        // Check for specific key presses (e.g., Enter key)
        if (event.key === 'Enter') {
            // Perform an action when Enter is pressed
            console.log('Enter key pressed: ', this.typedText);
            // Additional logic can go here
        }
    }
}