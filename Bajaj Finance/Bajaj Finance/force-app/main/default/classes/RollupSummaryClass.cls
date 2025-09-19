public class RollupSummaryClass {

    public static void updateRollupFieldOnAcc(Set<Id>AccId){
        list<Account> updateAcc = new list<Account>();
        for(Account acc : [Select Id,Name,loan_Amount__c,(Select id,loan_Amount__c from Contacts) from Account where Id In : AccId]){
            Decimal loanAmnt = 0;
            
            for(contact con : acc.contacts){
                loanAmnt = loanAmnt + con.loan_Amount__c!=null ? con.Loan_Amount__c : 0 ;
				
            }
            acc.Loan_Amount__c = loanAmnt;
            updateAcc.add(acc);
            
        }
        
        update updateAcc ;
    }
}