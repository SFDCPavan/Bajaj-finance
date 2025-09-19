public with sharing class MyProfileController {
    @AuraEnabled
    public static void updateMyProfile(List<String> educationValues) {
        // Retrieve the My_Profile__c record for the current user
        My_Profile__c profile = [
            SELECT Id, Education__c
            FROM My_Profile__c
            WHERE CreatedById = :UserInfo.getUserId()
            LIMIT 1
        ];

        // Update the Education field with the selected values
        profile.Education__c = String.join(educationValues, ';');

        // Update the record
        update profile;
    }
}