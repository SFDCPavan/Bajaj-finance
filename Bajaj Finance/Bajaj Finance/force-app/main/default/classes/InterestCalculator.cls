public class InterestCalculator {
    
    // Method to calculate the interest
    public static Decimal calculateInterest(Date startDate, Date endDate, Decimal principal, Decimal interestRate, Integer daysConvention) {
        
        // Validate that the startDate is earlier than the endDate
        if (startDate >= endDate) {
            throw new IllegalArgumentException('Start Date should be earlier than End Date');
        }

        // Calculate the number of days between the start and end date
        Integer daysBetween = startDate.daysBetween(endDate);
        system.debug('daysBetween :'+daysBetween);
        // Calculate time in years (days/365 or days/360 depending on the convention)
        Decimal timeInYears = Decimal.valueOf(daysBetween) / Decimal.valueOf(daysConvention);
        
        // Calculate the interest
        Decimal interest = principal * (interestRate / 100) * timeInYears;
        
        // Return the calculated interest
        return interest;
    }


    // Method to calculate daily interest
    public static Decimal calculateDailyInterest(Date startDate, Date endDate, Decimal principal, Decimal interestRate, Integer daysConvention) {
        
        // Validate that the startDate is earlier than the endDate
        if (startDate >= endDate) {
            throw new IllegalArgumentException('Start Date should be earlier than End Date');
        }

        Integer daysBetween = startDate.daysBetween(endDate);
        system.debug('daysBetween :'+daysBetween);

        // Calculate the daily interest using the formula
        Decimal dailyInterest = (principal * interestRate) / (daysConvention * 100);
        
        // Return the daily interest
        return dailyInterest;
    }

}