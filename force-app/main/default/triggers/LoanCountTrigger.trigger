trigger LoanCountTrigger on Loan__c (after insert, after update, after delete, after undelete) {

    LoanCountTriggerHandler.CountLoan(Trigger.new, Trigger.old);

    if(Trigger.isAfter && (Trigger.isUpdate || Trigger.isInsert)){
        LoanCountTriggerHandler.CreateLoanAccount(Trigger.new, Trigger.oldMap);
    }
    if(Trigger.isAfter && (Trigger.isUpdate || Trigger.isInsert)){
        LoanCountTriggerHandler.CreateEMI(Trigger.new, Trigger.oldMap);
    }
}