public class RenewController {
    public CL_Contract__c contract { get; set; } // Renamed from CL_Contract__c to contract
	public Id contractIDs;
    // Constructor to load the existing contract
    public RenewController() {
        // Assuming you're passing the contract ID as a parameter
        Id contractId = ApexPages.currentPage().getParameters().get('id');
        contractIDs = contractId;
        if (contractId != null) {
            contract = [SELECT Id, Terms__c, Frequency__c, First_Payment_Date__c, Interest_Rate__c, Time_Counting_Method__c 
                        FROM CL_Contract__c 
                        WHERE Id = :contractId LIMIT 1];
        } else {
            contract = new CL_Contract__c();
        }
    }

    // Method to save the contract renewal
    public PageReference saveRenewal() {
        try {
           
            LoanRepaymentSchedule.generateRepaymentSchedule(contractIDs);
			ExcludeoldRepaymentSchedules.archieveRepaymentSchedules(contractIDs);
            
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Investment Renewed successfully!'));
            return null;  
        } catch (Exception e) {
            // Handle any errors
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Error saving renewal: ' + e.getMessage()));
            return null;
        }
    }
}