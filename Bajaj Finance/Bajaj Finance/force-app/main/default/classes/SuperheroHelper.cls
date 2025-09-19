public class SuperheroHelper {

    // Method to handle the creation or deletion of gadgets based on changes to No_of_gadgets__c
    public static void updateGadgetsBasedOnSuperhero(List<SuperHero__c> oldSuperheroes, List<SuperHero__c> newSuperheroes) {
        
        // List to store gadgets to insert or delete
        List<Gadgets__c> gadgetsToInsert = new List<Gadgets__c>();
        List<Gadgets__c> gadgetsToDelete = new List<Gadgets__c>();
        
        // Iterate over the old and new SuperHero__c records
        for (Integer i = 0; i < oldSuperheroes.size(); i++) {
            SuperHero__c oldSH = oldSuperheroes[i];
            SuperHero__c newSH = newSuperheroes[i];

            // Only proceed if No_of_gadgets__c has changed
            if (oldSH.No_of_gadgets__c != newSH.No_of_gadgets__c) {
                Integer oldGadgetCount = oldSH.No_of_gadgets__c != null ? oldSH.No_of_gadgets__c.intValue() : 0;
                Integer newGadgetCount = newSH.No_of_gadgets__c != null ? newSH.No_of_gadgets__c.intValue() : 0;

                Integer gadgetDifference = newGadgetCount - oldGadgetCount;

                if (gadgetDifference > 0) {
                    // Create new gadgets if the count increases
                    for (Integer j = 0; j < gadgetDifference; i++) {
                        Gadgets__c g = new Gadgets__c();
                        g.Name = 'Test Gadget ' + j;  // Optionally make the name unique
                        g.SuperHero__c = newSH.Id;
                        gadgetsToInsert.add(g);
                    }
                } else if (gadgetDifference < 0) {
                    // Find gadgets to delete if the count decreases
                    Integer gadgetsToDeleteCount = Math.abs(gadgetDifference);  // Convert to positive

                    // Query existing gadgets to delete
                    List<Gadgets__c> existingGadgets = [
                        SELECT Id
                        FROM Gadgets__c
                        WHERE SuperHero__c = :newSH.Id
                        LIMIT :gadgetsToDeleteCount
                    ];

                    gadgetsToDelete.addAll(existingGadgets);  // Add gadgets to delete list
                }
            }
        }

        // Perform DML operations (insert and delete gadgets)
        if (!gadgetsToInsert.isEmpty()) {
            insert gadgetsToInsert;
            System.debug('Inserted ' + gadgetsToInsert.size() + ' gadgets.');
        }

        if (!gadgetsToDelete.isEmpty()) {
            delete gadgetsToDelete;
            System.debug('Deleted ' + gadgetsToDelete.size() + ' gadgets.');
        }
    }
}