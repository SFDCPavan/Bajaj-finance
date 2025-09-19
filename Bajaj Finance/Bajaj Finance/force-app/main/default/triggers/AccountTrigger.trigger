Trigger AccountTrigger on Account(before insert, before update, after insert){

    if(trigger.isbefore && (trigger.isupdate || trigger.isinsert)){ 
    

    }
    
    if(trigger.isafter && trigger.isinsert){
    }
     
}




























//accounthandler.now(trigger.new);
/*
public class accounthandler{
public static void now(List<Account>lstacc){
    for(Account acc : lstacc){
    if(acc.Name == 'Pavan'){
        acc.Name = 'Ram';
    }
   }
  }
}*/









 
 /*
 if(trigger.isBefore && trigger.isUpdate){    
     Account_Helper.checkPhoneValueUpdated(trigger.new, trigger.oldMap);  
 }*/