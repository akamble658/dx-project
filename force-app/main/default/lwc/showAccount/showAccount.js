import { LightningElement } from 'lwc';

const columns =[{label:'Id',fieldName:'Id'},
                {label:'Name',fieldName:'Name'}
];

export default class ShowAccount extends LightningElement {

    columns = columns;
}