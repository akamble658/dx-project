public with sharing class CustomerController {
    @AuraEnabled(cacheable=true)
    public static List<Customer__c> getCustomer() {
        return [Select Id, First_Name__c,
        Last_Name__c, Email__c,
        Customer_Status__c,Customer_Type__c from Customer__c LIMIT 10];
    }
}