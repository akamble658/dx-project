public with sharing class ServiceRequestTriggerHandler {
    public static void CreateCase(List<Service_Request__c> newrec) {
        List<Case> caselist = new List<Case>();
        for(Service_Request__c sr : newrec){
            Case ca = new Case();
            ca.Subject = sr.Subject__c;
            ca.Description = sr.Description__c;
            ca.Status = 'New';
            ca.Origin = 'Phone';
            ca.Customer__c = UserInfo.getUserId();
            caselist.add(ca);
        }
        if(!caselist.isEmpty()){
            insert caselist;
        }
    }
}