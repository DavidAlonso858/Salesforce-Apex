/**
 * @description       : Javascript file of ContactSearch
 * @author            : Cloud Coachers - OFR
 * @group             : 
 * @last modified on  : 26-09-2025
 * @last modified by  : Cloud Coachers - OFR
**/
import { LightningElement,track } from 'lwc';
import searchForContacts from '@salesforce/apex/ContactSearch.searchForContacts';

export default class ContactSearch extends LightningElement {
    zipCode='';
    contactName='';
    @track contacts;
    error;
    
    handleClick(){
        searchForContacts({ firstName: this.contactName, zipCode: this.zipCode })
        .then((result) => {
            this.contacts = result;
            this.error = undefined;
        })
        .catch((error) => {
            this.error = error;
            this.contacts = undefined;
        });
    }

    handleChangeName(event){
        this.contactName = event.target.value;
    }

    handleChangeZip(event){
        this.zipCode = event.target.value;
    }
}