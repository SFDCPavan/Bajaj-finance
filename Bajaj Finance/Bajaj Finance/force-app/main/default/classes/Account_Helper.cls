public class Account_Helper {  
  public static void checkPhoneValueUpdated(List<account> newList, Map<Id,Account> oldMap) {  
    for(Account accountRecord: newList){  
    if(accountRecord.SLA__c == 'gold' && oldMap.get(accountRecord.Id).SLA__c !=  'gold'){    
      accountRecord.SLAExpirationDate__c = date.today();
        
     }        
    }  
  }  
 }