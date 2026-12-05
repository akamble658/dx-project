import { LightningElement } from 'lwc';
import getCustomer from '@salesforce/apex/CustomerController.getCustomer'
const columns = [
    { label: 'First Name', fieldName: 'First_Name__c' },
    { label: 'Last Name', fieldName: 'Last_Name__c' },
    { label: 'Email', fieldName: 'Email__c' },
    { label: 'Status', fieldName: 'Customer_Status__c' },
    { label: 'Type', fieldName: 'Customer_Type__c' }
];
export default class GetCustomer extends LightningElement {
    columns = columns;
    customers=[];

    handleClick(){
        getCustomer()
            .then(result =>{
                this.customers = result;
            })
            .catch(error =>{
                console.error(error)
            });
    
    }
}