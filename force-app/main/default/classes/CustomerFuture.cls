global with sharing class CustomerFuture {
    @future(callout=true)
public static void sendCustomer(Set<Id> customerIds){

    List<Customer__c> customers = [
        SELECT Id, Name,
       First_Name__c,
       Middle_Name__c,
       Last_Name__c,
       Email__c,
       Mobile__c,
       Gender__c,
       Date_Of_Birth__c,
       Aadhar_Number__c,
       Address__c,
       City__c,
       Country__c,
       Customer_Type__c,
       Customer_Status__c,
       KYC_Status__c,
       Annual_Income__c,
       Number_Of_Loan__c,
       Branch__c
FROM Customer__c
WHERE Id IN :customerIds
    ];

    Http http = new Http();

    for(Customer__c cust : customers){
       CustomerWrapper wrap = new CustomerWrapper();

        wrap.customerId     = cust.Name; // IND-000002
        wrap.firstName      = cust.First_Name__c;
        wrap.middleName     = cust.Middle_Name__c;
        wrap.lastName       = cust.Last_Name__c;

        wrap.email          = cust.Email__c;
        wrap.mobile         = cust.Mobile__c;

        wrap.gender         = cust.Gender__c;
        wrap.dateOfBirth    = cust.Date_Of_Birth__c;

        wrap.aadharNumber   = cust.Aadhar_Number__c;

        wrap.address        = cust.Address__c;
        wrap.city           = cust.City__c;
        wrap.country        = cust.Country__c;

        wrap.customerType   = cust.Customer_Type__c;
        wrap.customerStatus = cust.Customer_Status__c;
        wrap.kycStatus      = cust.KYC_Status__c;

        wrap.annualIncome   = cust.Annual_Income__c;
        wrap.numberOfLoan   = Integer.valueOf(cust.Number_Of_Loan__c);

        wrap.branchId       = cust.Branch__c;
        HttpRequest req = new HttpRequest();

        req.setEndpoint('callout:WebHook');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');

        req.setBody(JSON.serialize(wrap));

        HttpResponse res = http.send(req);
    }
}
}