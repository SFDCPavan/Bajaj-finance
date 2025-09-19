public with sharing class CaseService {
    public static void closeCases (set<id>caseIds,String closingReason){
        if(caseIds == NULL || caseIds.size()==0){
            throw new CaseServiceException('You should have to tell me which class you have to close');
        }
        if(closingReason == NULL || closingReason == ''){
            throw new CaseServiceException('I won/t close a case without any reason');
        }
        
        List<case>CaseToClose = [ Select id,status,Reason from case where id in : caseIds ];
        List<case>closecases = new list<case>(); 
        
        for(case CaseToClos :  CaseToClose){
            CaseToClos.status = 'closed';
            CaseToClos.Reason = closingReason;
            closecases.add(CaseToClos);
        }
        savepoint sp = database.setSavepoint();
        if(closecases.size()>0){
            try{
                update closecases;
            }catch(Exception e){
                Database.rollback(sp);
                throw e;
            }   
        } 
    }
		public class CaseServiceException extends Exception {} 
}