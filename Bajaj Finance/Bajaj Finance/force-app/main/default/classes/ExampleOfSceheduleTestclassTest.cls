@istest
public class ExampleOfSceheduleTestclassTest {
	@istest
    public static void executemytest(){
        Account acc=new Account();
        acc.Name = 'Test';
        acc.Active__c = 'Yes';
        acc.Phone = '679686786';
        insert acc;
        
        string cron = '0 0 10 15 3 ?' ;
        ExampleOfSceheduleTestclass EOTSC = new ExampleOfSceheduleTestclass();
      
        test.startTest();
        Id jobid = system.schedule('bc', cron, EOTSC);
        test.stopTest();
        
        CronTrigger ct = [Select id,CronExpression from CronTrigger where id=:jobid];
        
        system.assertEquals(cron, ct.CronExpression);
        Integer count = [select count() from Account];
        system.assertEquals(0,count); 
        
    }
}