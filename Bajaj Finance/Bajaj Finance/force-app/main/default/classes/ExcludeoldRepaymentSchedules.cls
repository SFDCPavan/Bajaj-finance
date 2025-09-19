public class ExcludeoldRepaymentSchedules {
    public static void archieveRepaymentSchedules(Id loanId){
        
        List<RepaymentSchedule__c> ListToUpdateRS = new List<RepaymentSchedule__c>();
        
        List<RepaymentSchedule__c> RSRelatedToLoan = [Select Id, Name, CL_Contract__c from RepaymentSchedule__c 
                                                      Where CL_Contract__c=: loanId];
        
        for(RepaymentSchedule__c RS : RSRelatedToLoan ){
            RS.Is_Archieved__c = True;
            ListToUpdateRS.add(RS);
        }
        
        if(!ListToUpdateRS.IsEmpty()){
            update ListToUpdateRS;
        }
    }
}