public class FX_DuplicateAccountMerger implements database.batchable<SObject>,database.stateful {
    
    String AccountName;
    
     public FX_DuplicateAccountMerger(){
        
    }
    
    public FX_DuplicateAccountMerger(String name) {
          AccountName = name;
    }
    
    
    public database.querylocator start(database.batchablecontext bc){
         
        Schema.SObjectType accSObj = Schema.getGlobalDescribe().get('Account');
        Map<String,Schema.SObjectField> accfields = accSObj.getDescribe().fields.getMap();
        String query = 'Select ';
        List<string> nam = new list<String>{'Pavan'};
        
        
        for(String fieldName : accFields.keySet()) {
            if(!accFields.get(fieldName).getDescribe().isUpdateable())
                continue;
            
            query += fieldName+', ';
            
        }
        query = query.substring(0, query.length()-2);
        //query += ' from Account where Name In : nam';  
        query += ' from Account  order by createddate asc';
        //query += ' from Account where name = :AccountName and RecordType.Name = :recordTypeName order by createddate asc';
        
        //System.debug('Query is : '+query.substring(query.length()-100));
        System.debug('List size is :'+Database.query(query).size());
        System.Debug('query : '+query);
        return Database.getQueryLocator(query);
    }
    
    public void execute(Database.BatchableContext bc, List<Account>accounts){
        System.debug('Accounts List size: '+accounts.size());
        
        Map<String,List<Account>> accountMap = new Map<String,List<Account>>();
         
        List<Account> allAccounts;
        System.debug(accounts.size());
        Integer[] checkUsedAccount = new Integer[accounts.size()];
        
        for(integer i=0; i<accounts.size();i++){
            if(checkUsedAccount[i]!= 1){
                for(integer j=1; j<accounts.size();j++){
                    if(accounts.get(i).Name != null && accounts.get(i).Name == accounts.get(j).Name  ){  
                        //&& (accounts.get(i).BillingPostalCode!= null 
                       								//&&	accounts.get(i).BillingPostalCode == accounts.get(j).BillingPostalCode)
                        checkUsedAccount[j]=1;
                        if(accountMap.containskey(accounts.get(i).name)){
                            allAccounts = accountMap.get(accounts.get(i).name);
                            allAccounts.add(accounts.get(j));
                            accountMap.put(accounts.get(i).name,allAccounts);
                            system.debug('accountsMap: '+ accountMap);
                        }
                        else{
                             allAccounts = new List<Account>();
                             allAccounts.add(accounts.get(j));
                            accountMap.put(accounts.get(i).name,allAccounts);
                        }
                    }
                }
            }
        }
        
        try{
            for(String key: accountMap.keyset()){
                if(accountMap.get(key).size()>1){
                    system.debug('calling doMerging');
                    doMerging(accountMap.get(key));
                }
            }
            
        }catch(exception ex){
            System.debug('Error Message :'+ex.getMessage());
            System.debug('Error stack trace :'+ex.getStackTraceString());
            System.debug('Cause of Error :'+ex.getCause());
            System.debug('Error at line :'+ex.getLineNumber());
        }
        
    }
    
    public void doMerging(List<Account> similarAccounts){
        system.debug('Inside do merging');
        System.debug('similarAccounts size is: '+similarAccounts.size());
        
        Account latestAccount = new Account();
        Account mainAccount = similarAccounts[similarAccounts.size()-1];
        
        Schema.SObjectType accSObj = Schema.getGlobalDescribe().get('Account');
		Map<String,Schema.SobjectField> accfields = accSObj.getDescribe().fields.getMap();     
        
        for(String fieldName : accfields.keySet()){
            if(!accFields.get(fieldName).getDescribe().isUpdateable())
                continue;
            if(latestAccount.get(fieldName) != null)
              mainAccount.put(fieldName, latestAccount.get(fieldName));
              system.debug('main account: '+mainAccount);
        }
        
        for(Account acc : similarAccounts){
             system.debug('acc:'+ acc);
            try{
                merge mainAccount acc;
                system.debug('merge succesfully');
            }catch(exception e){
                System.debug('Unable to merge Accounts because: '+e.getMessage());
            }
        }
         system.debug('Main Account: '+mainAccount );
    }
    
	
    Public void finish(Database.BatchableContext bc){
        system.debug('Finished');
    }
        
}