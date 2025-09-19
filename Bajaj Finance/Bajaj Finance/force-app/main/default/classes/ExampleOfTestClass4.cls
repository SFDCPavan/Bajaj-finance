public class ExampleOfTestClass4 {
    public void create(){
		Account acc = new Account();
        acc.Name = 'Test';
        acc.Active__c = 'Yes';
        acc.Phone = '679686786';
        insert acc;
    }
    
    public void updatedata(){
        list<Account>lstacc = [select id,name,Phone,Active__c from Account where CreatedDate = Today];
        for(Account acc : lstacc){
            acc.Rating = 'Hot';
            acc.phone = '97980900';            
        }
        update lstacc;
    }      
      
    public void deletedata(){
        
        list<Account>lstacc = [select id,name,Phone,Active__c from Account where CreatedDate = Today];
		delete lstacc;
    }
}