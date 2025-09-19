trigger SuperHerTrigger on SuperHero__c (before update) {
    
    // Call the helper method to update gadgets based on the old and new values of No_of_gadgets__c
    SuperheroHelper.updateGadgetsBasedOnSuperhero(Trigger.old, Trigger.new);
}