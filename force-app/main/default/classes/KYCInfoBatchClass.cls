public with sharing class KYCInfoBatchClass implements Database.Batchable<SObject>, Database.RaisesPlatformEvents {

    public Database.QueryLocator start(Database.BatchableContext context) {
        // TODO: add a WHERE clause to filter records
        return Database.getQueryLocator(
            [SELECT Id,Name, Email__c,KYC_Status__c, Customer_Status__c 
             FROM Customer__c
            WHERE KYC_Status__c ='In Progress' AND Customer_Status__c = 'Active']);
    }

    public void execute(Database.BatchableContext context, List<SObject> scope) {
        List<Customer__c> clist = (List<Customer__c>)scope;

         List<Messaging.SingleEmailMessage> emailList =
            new List<Messaging.SingleEmailMessage>();

        for(Customer__c cust : cList){

            if(cust.Email__c != null){

                Messaging.SingleEmailMessage mail =
                    new Messaging.SingleEmailMessage();

                mail.setToAddresses(
                    new List<String>{
                        cust.Email__c
                    }
                );

                mail.setSubject(
                    'Complete Your KYC'
                );

                mail.setPlainTextBody(

                    'Dear ' + cust.Name +

                    ',\n\nYour KYC status is currently In Progress.' +

                    ' Please complete the KYC process to continue using banking services.' +

                    '\n\nRegards,\nBank Team'

                );

                emailList.add(mail);
            }
        }

        if(!emailList.isEmpty()){

            Messaging.sendEmail(
                emailList
            );
        }
    }

    public void finish(Database.BatchableContext context) {
         System.debug(
            'KYC Email Batch Completed'
        );

    }
}