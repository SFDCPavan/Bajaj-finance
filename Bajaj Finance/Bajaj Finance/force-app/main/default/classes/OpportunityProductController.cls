/**
* @File Name : OpportunityProductController.cls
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
public with sharing class OpportunityProductController {
    @AuraEnabled(cacheable=true)
    public static List<OpportunityLineItem> getProducts(Id opportunityId) {
        return [
            SELECT Id, Quantity, TotalPrice, PricebookEntry.Name 
            FROM OpportunityLineItem 
            WHERE OpportunityId = :opportunityId
        ];
    }
}