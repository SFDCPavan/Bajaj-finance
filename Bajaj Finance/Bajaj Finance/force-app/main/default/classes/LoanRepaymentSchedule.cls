public class LoanRepaymentSchedule {

    public static void generateRepaymentSchedules(Id recordId, Integer term, Integer interstRate, String freq, Date firstInstallmentDate) {
        
        List<CL_Contract__c> loanList = [SELECT Id, Principal_Advance_Remaining__c, Terms__c, Frequency__c, Interest_Rate__c, 
                                          First_Payment_Date__c, Time_Counting_Method__c 
                                          FROM CL_Contract__c 
                                          WHERE Id = :recordId];  
        
        List<RepaymentSchedule__c> repaymentScheduleList = new List<RepaymentSchedule__c>();

        for (CL_Contract__c loan : loanList) {
            
            Integer terms = term ;  
            Integer interestRate = interstRate ;  
            String frequency = freq; 
            Date firstPaymentDate = firstInstallmentDate ;  
            Decimal principal = loan.Principal_Advance_Remaining__c;
            Decimal interestRateDecimal = interestRate / 100; 
            Integer paymentFrequencyMultiplier;
            Integer totalPayments;

            if (frequency == 'Yearly') {
                paymentFrequencyMultiplier = 1;
                totalPayments = terms;
            } else if (frequency == 'Quarterly') {
                paymentFrequencyMultiplier = 3; 
                totalPayments = terms * 4; 
            } else if (frequency == 'Monthly') {
                paymentFrequencyMultiplier = 12; 
                totalPayments = terms * 12; 
            } else {
                continue; 
            }

            Integer monthsBetweenPayments = 12 / paymentFrequencyMultiplier;

            Date paymentDate = firstPaymentDate;
            Decimal remainingBalance = principal;

            for (Integer i = 1; i <= totalPayments; i++) {
                Decimal interestPayment = remainingBalance * interestRateDecimal * (monthsBetweenPayments / 12.0);
                
                Decimal principalPaymentAmount = principal / totalPayments;

                Decimal totalPayment = interestPayment + principalPaymentAmount;
                RepaymentSchedule__c repayment = new RepaymentSchedule__c();
                repayment.CL_Contract__c = loan.Id;
                repayment.Payment_Date__c = paymentDate;
                repayment.Payment_Amount__c = totalPayment.setScale(2);
                repayment.Interest_Amount__c = interestPayment.setScale(2);
                repayment.Principal_Amount__c = principalPaymentAmount.setScale(2);
                repayment.Remaining_Balance__c = (remainingBalance - principalPaymentAmount).setScale(2);
                
                repaymentScheduleList.add(repayment);
                remainingBalance -= principalPaymentAmount;
                paymentDate = paymentDate.addMonths(monthsBetweenPayments);
            }
        }

        if (!repaymentScheduleList.isEmpty()) {
            insert repaymentScheduleList;
        }
    }
}