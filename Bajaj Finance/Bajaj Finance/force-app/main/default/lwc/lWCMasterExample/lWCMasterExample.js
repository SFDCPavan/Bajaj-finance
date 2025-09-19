import { LightningElement, api, wire, track} from 'lwc';
import getAccounts from '@salesforce/apex/LWCExampleController.getAccounts';
import createAccount from '@salesforce/apex/LWCExampleController.createAccount';
export default class LWCMasterExample extends LightningElement{


    @api AccountName;

    @track accounts = [];

    //wire method to fetch the account records 
    @wire(getAccounts)
    myWireAccount({error, data}){
        if(data){
            this.accounts = data;
        }else if(error){
            console.log('error occured', error);
        }
    }





}