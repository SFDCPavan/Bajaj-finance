public with sharing class MassUpdateContactController {

    @AuraEnabled(cacheable=true)
    public static List<Contact> getRelatedContacts(Id accountId) {
        return [SELECT Id, FirstName, LastName, Email FROM Contact WHERE AccountId = :accountId];
    }

    @AuraEnabled
    public static void updateContacts(List<Contact> contacts) {
        update contacts;
    }
}