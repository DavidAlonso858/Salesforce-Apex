 import { LightningElement } from 'lwc';
 import searchForContacts from '@salesforce/apex/ContactSearch.searchForContacts';
 export default class ContactSearch2 extends LightningElement {
   zipCode='';
   contactName='';
   contacts;
   error;
  
   handleClick(){
       searchForContacts({ lastName: this.contactName, postalCode: this.zipCode })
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