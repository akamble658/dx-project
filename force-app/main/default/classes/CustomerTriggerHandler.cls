public with sharing class CustomerTriggerHandler {
   public static void sendToWebhook(List<Customer__c> customers){

        Set<Id> customerIds = new Set<Id>();

        for(Customer__c cust : customers){
            customerIds.add(cust.Id);
        }

        if(!customerIds.isEmpty()){
            CustomerFuture.sendCustomer(customerIds);
        }
    }
}