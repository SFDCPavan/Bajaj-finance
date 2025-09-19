@istest
public class CaseServiceTest {
    
    @istest
    public static void testCloseCasesShouldCloseCasesWithTheSpecifiedReason(){
        setupTests();
        set<id>insertedCasesId  = new set<id>();
        for(case c : [select id from case]){
            insertedCasesId.add(c.id);
        }
        
        system.assertEquals(100, insertedCasesId.size());
        CaseService.closeCases(insertedCasesId,'This is my test reason');
        system.assertEquals(100,[select id from case WHERE Status = 'Closed' AND Reason = 'This is my test reason'].size());
    }
    
    public static void testCloseCasesShouldThrowACaseServiceExceptionWithoutCasesToClose(){
        try{
            CaseService.closeCases(new set<id>(),'');  
            system.assert(False);
            
        }catch(CaseService.CaseServiceException e){
            System.assertEquals('You should tell me which cases you wanna close', e.getMessage());
        }
    } 
		
    @istest
    public static void testCloseCasesShouldThrowACaseServiceExceptionWithoutReason() {
        setupTests();
         Set<Id> insertedCasesId = new Set<Id>();
        for(case c : [select id from case]){
            insertedCasesId.add(c.id);
        }
        
        system.assertEquals(100, insertedCasesId.size());
        try{
            CaseService.closeCases(new set<id>(), '');
            system.assert(false);
        }catch(CaseService.CaseServiceException e){
            system.assertEquals('i won/t close any case without any reason', e.getMessage());
        }
    }
    
    private static void setuptests(){
        list<case>testcases = new list<case>();
        for(integer i = 0 ; i<100; i++){
            testcases.add(new case( subject = 'This is test case number'+ i,status = 'New' ));
            
        }
        insert testcases;  
    }
}