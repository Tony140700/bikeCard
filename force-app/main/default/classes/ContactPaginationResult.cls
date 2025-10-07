/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 10-06-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class ContactPaginationResult {
    
    @AuraEnabled public List<Contact> contacts;
    @AuraEnabled public Integer totalRecords;
    @AuraEnabled public Integer totalPages;
    
    public ContactPaginationResult(List<Contact> contacts, Integer totalRecords, Integer totalPages) {
        this.contacts = contacts;
        this.totalRecords = totalRecords;
        this.totalPages = totalPages;
    }
}