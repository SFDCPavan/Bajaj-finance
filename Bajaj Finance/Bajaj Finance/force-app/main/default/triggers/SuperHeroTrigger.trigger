trigger SuperHeroTrigger on Superhero__c (before Insert, before Update,after insert,after update, after delete){

    
        if(trigger.isinsert){
            CreateGadgets.createGadgetsBasedOnSuperhero(trigger.new);
        }
         
    }