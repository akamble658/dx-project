public with sharing class EMIReminderJob implements Schedulable {
    public void execute(SchedulableContext sc) {

        List<EMI__c> emilist =[SELECT Id, EMI_Status__c, Due_Date__c
            FROM EMI__c
            WHERE EMI_Status__c = 'Pending' 
            AND Due_Date__c = THIS_MONTH
        ];

        for(EMI__c emi : emiList){
            emi.EMI_Status__c = 'Due';
        }

        update emiList;

    }
}