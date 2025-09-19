/**
* @File Name : AccountController .cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : September 11, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | September 11, 2025 |   | Initial Version
**/

// File: AccountController.cls
public with sharing class AccountController {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        return [SELECT Id, Name, Industry, Phone, Type FROM Account LIMIT 50];
    }
}