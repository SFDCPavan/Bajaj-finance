@istest
public class ExampleOfTestClass4Test {
	@istest
    public static void createtest(){
        ExampleOfTestClass4 EOT = new ExampleOfTestClass4();
        EOT.create();
        
        Integer count = [select Count() from account where name = 'Test'];
        system.assertEquals(1, count);
          
    }
    
    @istest
    public static void insertdata(){
        ExampleOfTestClass4 EOT = new ExampleOfTestClass4();
        Account acc=new Account();
        acc.Name = 'Test';
        acc.Active__c = 'Yes';
        acc.Phone = '679686786';
        insert acc;
        
        EOT.updatedata();
		acc.name='test2';
        acc.Active__c = 'No';
        acc.Phone = '789779798';
        update acc;
    }
    @istest
    public static void deletedataTest(){
            
        ExampleOfTestClass4 EOT = new ExampleOfTestClass4();
		Account acc=new Account();
        acc.Name = 'Test';
        acc.Active__c = 'Yes';
        acc.Phone = '679686786';
        insert acc;
      
        EOT.deletedata();
        delete acc;
    }
}