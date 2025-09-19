public with sharing class LWCExampleController {
    
    // Method to fetch accounts (used with @wire)
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        return [SELECT Id, Name FROM Account LIMIT 10];
    }

    // Imperative Apex method to create a new Account
    @AuraEnabled
    public static Account createAccount(String accountName) {
        Account newAccount = new Account(Name = accountName);
        insert newAccount;
        return newAccount;
    }
}