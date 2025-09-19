import { LightningElement } from 'lwc';
export default class GoodSon extends LightningElement{

    message = 'Hey.. How are you';


    sendDataToParent(){

        // //create customevent
        // const CustomEvent =  new CustomEvent('message', {
        //     detail : {
        //         message: "hell guys//"
        //     }
        // });


        // this.dispatchEvent(CustomEvent);

    }
}