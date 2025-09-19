public with sharing class RenewInvestmentHandler {

    @AuraEnabled
    public static void saveDataFromLWC(Map<String, Object> data) {
        // Print the incoming payload
        System.debug('Payload received in Apex: ' + data); 

        // You can access the fields like this:
        String terms = (String) data.get('terms');
        Integer term = Integer.valueof(terms);
        String interestRate = (String) data.get('interestRate');
        Integer interstRate = Integer.valueof(interestRate);
        String frequency = (String) data.get('frequency');
        String firstInstallmentDate = (String) data.get('firstInstallmentDate');
        Date firstPaymentDate = Date.valueof(firstInstallmentDate);
        String recordId = (String) data.get('recordId');
		Id LoanId = Id.valueof(recordId);
        ExcludeoldRepaymentSchedules.archieveRepaymentSchedules(LoanId);
		RenewRepaymentSchedule.generateNewRepaymentSchedules(LoanId,term,interstRate,frequency,firstPaymentDate);
    }
}