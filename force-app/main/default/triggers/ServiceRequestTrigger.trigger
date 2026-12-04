trigger ServiceRequestTrigger on Service_Request__c (after insert) {
    ServiceRequestTriggerHandler.CreateCase(Trigger.new);
}