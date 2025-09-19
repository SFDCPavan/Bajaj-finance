public class MyOpportunityListController {
    
    @AuraEnabled
    public static List<Opportunity>fetchOpportunity(string SearchKeyword){
        List<Opportunity>returnList = new List<Opportunity>();
        
        //if search value is null then return all opps. else search accordingly
        
        string searchkey = String.isBlank(SearchKeyword)?'%%':SearchKeyword+'%';
        
        returnList =  [SELECT Id,Name,CloseDate,Amount 
                       FROM Opportunity
                       WHERE Name Like :searchkey
                       Limit 15];
        
        return returnList;
    }
  

}