public class UpdateIndustryOnAcc {
    public static void updateindustry(list<Account>lstacc){
        map<id,string>MapAcc = new map<id,string>();
        for(account acc : lstacc) {
            MapAcc.put(acc.id,acc.industry); 
            acc.Industry_Sub_Type__c = MapAcc.get(acc.id); 
        }  
    } 

}