Global class ExampleOfTestClassForBatchJob1 implements database.Batchable<sObject> {
    global database.QueryLocator start(database.BatchableContext BC){
   			 return Database.getQueryLocator('select id,name from Account');
    }
    global void execute(database.BatchableContext bc,list<Account>accounts){
        for(Account acc: accounts){
            acc.rating = 'Hot';
        } 
        Update accounts;
    }  
    global void finish(database.BatchableContext bc){
         
    }
}