global class FXDuplicateAccountMerger implements database.Batchable<SObject>, database.stateful{

    String AccountName;

    public FXDuplicateAccountMerger(String accNAme) {
        AccountName = accNAme;
        system.debug('AccountName!@: '+AccountName);
    }

    public Database.QueryLocator start(Database.BatchableContext BC) {
        
        Schema.SObjectType accSObj = Schema.getGlobalDescribe().get('Account');
        Map<String,Schema.SObjectField> accfields = accSObj.getDescribe().fields.getMap();

        String query = 'Select';

        for(String s:accfields.keySet() ){
            query+=s;
        }
        query = 'From Account';
        System.debug('query'+query);

        return Database.getQueryLocator(query);
        
    }

    public void execute(Database.BatchableContext BC, List<Account>Scope){
            
        system.debug('Scope::'+Scope);
        system.debug('Scope::'+Scope.size());
            
    }
    public void finish(Database.BatchableContext BC){

    }
}