public class MainClass001 {
    
    public static void methodOfmainClass(){
        List<string> elements = new List<String>{ 'apple','banana','apple','batata','kanda','batata','mango'};
            
         //create a map to store the frequency of element
         map<string,integer> mapofnumber = new map<String,integer>();
        
        for(string s : elements){
            if(mapofnumber.containskey(s)){
                mapofnumber.put(s,mapofnumber.get(s) + 1);
            }else{
                mapofnumber.put(s,1);
            }
        }
        
        for(string ss : mapofnumber.keyset()){
            system.debug( ss+'s : '+mapofnumber.get(ss));
        }
        
    }

}