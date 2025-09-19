public class RenewRepaymentSchedule {	
    public static void generateNewRepaymentSchedules(Id recordId, Integer term, Integer interstRate, String freq, Date firstInstallmentDate) {
        
        List<CL_Contract__c> loanList = [SELECT Id, Principal_Advance_Remaining__c, Terms__c, Frequency__c, Interest_Rate__c,dateOfOrigination__c,
                                          First_Payment_Date__c, Time_Counting_Method__c
                                          FROM CL_Contract__c 
                                          WHERE Id = :recordId];  
        
        List<RepaymentSchedule__c> repaymentScheduleList = new List<RepaymentSchedule__c>();
        
        // Get the date of origination (assuming it's stored in Date_of_Origination__c)
        Date dateOfOrigination = loanList[0].dateOfOrigination__c;
        Date nextInterestStartDate = firstInstallmentDate.addYears(term+1);

        Date DateOfMaturity ;  //pass date of maturity from facility
        Date DatePrincipalStart = DateOfMaturity.addYears(1);
    
        for (CL_Contract__c loan : loanList) {
            
            Integer terms = term;  
            Integer interestRate = interstRate;  
            Integer daysConvention = 366;  // Assuming leap year convention
            String frequency = freq; 
            Date firstPaymentDate = firstInstallmentDate;  
            
            Decimal principal = loan.Principal_Advance_Remaining__c;
            Decimal interestRateDecimal = interestRate / 100; 
            system.debug('values : ' + terms + interestRate + daysConvention + frequency + firstPaymentDate + principal + interestRateDecimal);

            Decimal yearlyInterest = principal * (interestRate / 100) * 1;
            Integer paymentFrequencyMultiplier;
            Integer totalPayments;

            if (frequency == 'Annually') {
                paymentFrequencyMultiplier = 1;
                totalPayments = terms;
            } else if (frequency == 'Quarterly') {
                paymentFrequencyMultiplier = 3; 
                totalPayments = terms * 4; 
            } else {
                continue; 
            }

            Integer monthsBetweenPayments = 12 / paymentFrequencyMultiplier;

            Date paymentDate = firstPaymentDate;
            Decimal remainingBalance = principal;

            // For the first repayment schedule, calculate interest from Date of Origination to the first payment date
            Date lastPaymentDate = dateOfOrigination;

            for (Integer i = 1; i <= totalPayments; i++) {
                Decimal interestAmount;
                if (i == 1) {
                    // For the first payment, calculate interest from Date of Origination to the first payment date
                    interestAmount = InterestCalculator.calculateInterest(lastPaymentDate, paymentDate, remainingBalance, interestRate, daysConvention);
                    system.debug('First Interest Amount: ' + interestAmount);
                } else {
                    // For subsequent payments, calculate interest between the previous payment date and current payment date
                    interestAmount = InterestCalculator.calculateInterest(lastPaymentDate, paymentDate, remainingBalance, interestRate, daysConvention);
                    system.debug('Interest Amount for Payment ' + i + ': ' + interestAmount);
                }

                // Assuming principalPaymentAmount needs to be calculated
                Decimal principalPaymentAmount = 0; // Calculate principal payment based on payment structure

                Decimal totalPayment = interestAmount + principalPaymentAmount;

                RepaymentSchedule__c repayment = new RepaymentSchedule__c();
                repayment.CL_Contract__c = loan.Id;
                repayment.Payment_Date__c = paymentDate;
                repayment.Payment_Amount__c = totalPayment.setScale(2);
                repayment.Interest_Amount__c = interestAmount.setScale(2);
                repayment.Principal_Amount__c = principalPaymentAmount.setScale(2);
                repayment.Remaining_Balance__c = remainingBalance.setScale(2);
                
                repaymentScheduleList.add(repayment);
                remainingBalance -= principalPaymentAmount; // Reduce the balance after each payment

                // Update the last payment date
                lastPaymentDate = paymentDate;
            }
        }


        

        // Insert the repayment schedules if any exist
        if (!repaymentScheduleList.isEmpty()) {
            insert repaymentScheduleList;
            generateRepaymentSchforprincipal(recordId ,DatePrincipalStart, term, interstRate,  freq,nextInterestStartDate );
        }
    }

    public static void generateRepaymentSchforprincipal(Id recordId, Date DatePrincipalStart, Integer term, Integer interstRate, String freq, Date nextInterestStartDate){
        
    }
}