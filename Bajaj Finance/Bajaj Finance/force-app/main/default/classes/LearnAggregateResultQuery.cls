public class LearnAggregateResultQuery {
    public static Map<Id,Integer> main(){
        
        Map<Id,Integer> mapOfAccIds = new Map<Id,Integer>();
        for(AggregateResult ar : [Select Accountid, COUNT(Id)totalCount from Contact GROUP BY Accountid]){
            
           	mapOfAccIds.put( (Id)ar.get('Accountid'), (integer)ar.get('totalCount'));
        }
        
        return mapOfAccIds;
        
    }

}