public class InvoiceHandler {
    public static void keepUpdatedInvoiceAmount(Set<id>AccountId){
        
        List<Account> AccountToUpdate = new List<Account>(); //Total_Invoice_Amount__c
        
        for(AggregateResult ar: [Select Account__c, SUM(Invoice_Amount__c) totalAmount from Invoice__c
                                 WHERE Account__c In : AccountId GROUP BY Account__c]){
                                     
              Id accId = (Id)ar.get('Account__c'); 
              Decimal totalAmnt = (Decimal)ar.get('totalAmount');    
              
              Account acc = new Account(Id = accId);
              acc.Total_Invoice_Amount__c = totalAmnt!=null ? totalAmnt : 0;
              AccountToUpdate.add(acc);                     
         }
        
        if(!AccountToUpdate.isEmpty()){
            update AccountToUpdate;
        }
    }
}


/*
trigger InvoiceTrigger on Invoice__c (After Insert, after update, after delete, after undelete) {
    Set<Id> AccountIds = new Set<Id>();
    
    if(trigger.isinsert || trigger.isupdate || trigger.isdelete || trigger.isundelete){
    for(Invoice__c  IV : trigger.Isdelete ? trigger.old : trigger.new){
        AccountIds.add(IV.Account__c);
    }
  }
  
  if(!AccountIds.isEmpty()){
      InvoiceHandler.keepUpdatedInvoiceAmount(AccountIds);
  }
}
*/