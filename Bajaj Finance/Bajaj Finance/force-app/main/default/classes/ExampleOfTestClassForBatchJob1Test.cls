@istest
public class ExampleOfTestClassForBatchJob1Test {
	@istest
    public static void TestBatchclass(){
        Account acc=new Account();
        acc.Name = 'Test';
        acc.Active__c = 'Yes';
        acc.Phone = '679686786';
        insert acc;
        
        ExampleOfTestClassForBatchJob1 BJ = new ExampleOfTestClassForBatchJob1();
        test.startTest();
        Id Jobid = Database.executeBatch(BJ,5);
        test.stopTest();
        
        Account acct = [select id,rating from Account];
        system.assertEquals('Hot', acc.Rating); 
         
    }
}