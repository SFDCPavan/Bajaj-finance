public class CreateGadgets {
    
    Public static void createGadgetsBasedOnSuperhero(List<SuperHero__c>lstSuperhero){
        
        List<Gadgets__c> gadgetsToInsert = new List<Gadgets__c>();
        Decimal noOfG = 0;
        Map<Id,Decimal> mopte = new map<id,Decimal>();
        
        for(SuperHero__c SH : lstSuperhero){
            if(SH.No_of_gadgets__c != null){
                noOfG = SH.No_of_gadgets__c;
                system.debug('noofg:'+noOfG);
                 mopte.put(SH.Id,noOfG);
            }
        }
        
        for(Id ShH : mopte.keyset()){
            
            Decimal noofch = mopte.get(ShH);
            
            for(integer i = 0 ; i<noofch ; i++){
                Gadgets__c g = new Gadgets__c();
                g.name = 'Test';
                g.SuperHero__c = ShH;
                gadgetsToInsert.add(g);
            }
        }
        
        if(!gadgetsToInsert.IsEmpty()){
            Insert gadgetsToInsert;
            system.debug('inseted');
        }
        
    }
    
}