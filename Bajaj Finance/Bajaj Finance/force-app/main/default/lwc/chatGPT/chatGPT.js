import { LightningElement } from 'lwc';
export default class ChatGPT extends LightningElement {


  //url = 'https://app-dev.ciondigital.com/ai-agents/afe647c9-d85b-4646-9aa2-ca82af92b8bb/sub-agents'

    url = 'https://chatgpt.com/'

  handleClick() {
        //window.open(this.url, '_blank')
        window.open('https://chatgpt.com/', 'popupWindow', 'width=600,height=400,resizable=yes');
    }


  
    // connectedCallback() {
    //     this.openUrlInNewTab();
    //     setTimeout(() => {
    //         this.closeAction();
    //     }, 100); // Delay to ensure the action screen closes after opening the URL
    // }
    //alert('Button clicked!');

    // openUrlInNewTab() {
    //     window.open(this.url, '_blank');
    // }

    // closeAction() {
    //     this.dispatchEvent(new CloseActionScreenEvent());
    // }

}