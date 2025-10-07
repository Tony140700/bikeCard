/**
 * @description       :
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             :
 * @last modified on  : 10-06-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
 **/
public with sharing class ContactController {
    @AuraEnabled(cacheable=true)
    public static ContactPaginationResult getContactsPaginated(
        Id accountId,
    Integer pageSize,
    Integer pageNumber,
    String searchKey,
    String sortBy,
    String sortDirection
    ) {
        if (accountId == null || pageSize == null || pageNumber == null) {
            throw new IllegalArgumentException('Parámetros requeridos faltantes.');
        }
        
        String filter = '';
        if (String.isNotBlank(searchKey)) {
            searchKey = '%' + searchKey + '%';
            filter = ' AND (Name LIKE :searchKey OR Email LIKE :searchKey OR Title LIKE :searchKey) ';
        }
        
        Set<String> allowedSortFields = new Set<String>{'Name', 'Email', 'Title', 'CreatedDate'};
        if (!allowedSortFields.contains(sortBy)) {
            sortBy = 'Name';
        }
        
        if (sortDirection != 'ASC' && sortDirection != 'DESC') {
            sortDirection = 'ASC';
        }
        
        String countQuery = 'SELECT COUNT() FROM Contact WHERE AccountId = :accountId ' + filter;
        Integer totalRecords = Database.countQuery(countQuery);
        Integer totalPages = (Integer)Math.ceil((Decimal)totalRecords / pageSize);
        
        Integer offsetSize = (pageNumber - 1) * pageSize;
        String dataQuery = 'SELECT Id, Name, Email, Title FROM Contact WHERE AccountId = :accountId ' + filter +
            ' ORDER BY ' + sortBy + ' ' + sortDirection +
            ' LIMIT :pageSize OFFSET :offsetSize';
        
        List<Contact> contacts = Database.query(dataQuery);
        
        return new ContactPaginationResult(contacts, totalRecords, totalPages);
    }
    
    @AuraEnabled
    public static ContactPaginationResult getContactsPaginatedNoCache(
        Id accountId,
    Integer pageSize,
    Integer pageNumber,
    String searchKey,
    String sortBy,
    String sortDirection
    ) {
        return getContactsPaginated(accountId, pageSize, pageNumber, searchKey, sortBy, sortDirection);
    }
    
}