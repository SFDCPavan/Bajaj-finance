/**
* @File Name : LoanTermController.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : November 18, 2024
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | November 18, 2024 |   | Initial Version
**/

public with sharing class LoanTermsController {
    @AuraEnabled
    public static void saveLoanTerms(Map<String, Object> loanTermsData) {
        try {
            // Extract data from the input map
            Integer terms = (Integer) loanTermsData.get('terms');
            Decimal interestRate = Decimal.valueOf((String) loanTermsData.get('interestRate'));
            String frequency = (String) loanTermsData.get('frequency');
            Date firstInstallmentDate = Date.valueOf((String) loanTermsData.get('firstInstallmentDate'));
			String recordId = (String) loanTermsData.get('recordId');
            // Implement logic to save this data (e.g., save to a custom object or update a record)
            System.debug('Terms: ' + terms);
            System.debug('Interest Rate: ' + interestRate);
            System.debug('Frequency: ' + frequency);
            System.debug('First Installment Date: ' + firstInstallmentDate);

            LoanRepaymentSchedule.generateRepaymentSchedule(recordId);
            
        } catch (Exception e) {
            throw new AuraHandledException('Failed to save loan terms: ' + e.getMessage());
        }
    }
}