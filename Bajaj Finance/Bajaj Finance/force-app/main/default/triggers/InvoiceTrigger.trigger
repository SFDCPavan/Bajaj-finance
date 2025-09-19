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