public with sharing class LoanCountTriggerHandler {
    public static void CountLoan(List<Loan__c>newrec, List<Loan__c> oldrec) {
        set<Id> accountids = new set<Id>();
        if(newrec != null){
            for(Loan__c loan : newrec){
                if(loan.Customer__c != null){
                    accountids.add(loan.Customer__c);
                }
            }
        }
        if(oldrec != null){
            for(Loan__c loan : oldrec){
                if(loan.Customer__c != null){
                    accountids.add(loan.Customer__c);
                }
            }
        }
        List<AggregateResult> arlist =[SELECT Customer__c acid, COUNT(Id) totalcount
                                        FROM Loan__c 
                                        WHERE Customer__c IN: accountids
                                        GROUP BY Customer__c];
        Map<Id, Integer> accmap = new Map<Id, Integer>();
        for(AggregateResult ar : arlist){
            accmap.put((Id)ar.get('acid'),(Integer)ar.get('totalcount'));
        }
        List<Customer__c> acclist = new List<Customer__c>();
        for(Id accId : accountids){
            Customer__c acc = new Customer__c();
            acc.Id = accId;
            acc.Number_Of_Loan__c = accmap.containsKey(accId) ? accmap.get(accId) : 0;
            acclist.add(acc);
        }
        if(!acclist.isEmpty()){
            update acclist;
        }
    }

    public static void CreateLoanAccount(List<Loan__c> newrec, Map<Id, Loan__c> oldrecmap){

        List<Loan_Account__c> loanlist = new List<Loan_Account__c>();
        for(Loan__c loan : newrec){
            if(loan.Loan_Status__c == 'Approved' && oldrecmap.get(loan.Id).Loan_Status__c != 'Approved'){
                Loan_Account__c lo = new Loan_Account__c();
                lo.Name = loan.Customer__c;
                lo.Loan__c = loan.Id;
                loanlist.add(lo);
            }
            
        }
        if(!loanlist.isEmpty()){
                insert loanlist;
            }
    }
    
    public static void CreateEMI(List<Loan__c> newrec,
                             Map<Id, Loan__c> oldrecmap){

    List<EMI__c> emiList = new List<EMI__c>();

    for(Loan__c loan : newrec){

        if(loan.Loan_Status__c == 'Approved' &&
           oldrecmap.get(loan.Id).Loan_Status__c != 'Approved'){

            for(Integer i = 1; i <= loan.Tenure_Month__c; i++){

                EMI__c emi = new EMI__c();

                emi.Name = 'EMI-' + i;
                emi.Loan__c = loan.Id;
                emi.EMI_Number__c = i;
                emi.EMI_Status__c = 'Pending';

                emiList.add(emi);
            }
        }
    }

    if(!emiList.isEmpty()){
        insert emiList;
    }
}
}