/**
 * @Name CaseServiceManager
 * @author Antonio Lugones <tony.lugones00@gmail.com>
 * @version 1.0
 * @since 1.0
 * @description:
 *
 *crear el campo personalizado
 */



public with sharing class CaseService {
    
    public static Case CrearCaso(Case c){
        
        
        if(String.isBlank(c.Subject)){
            throw new IllegalArgumentException( ' El campo Subject no puede estar vacio');
        }
        
        if(String.isBlank(c.Status)){
            throw new IllegalArgumentException( ' El campo Status no puede estar vacio');
        }
        
        if(String.isBlank(c.Type)){
            throw new IllegalArgumentException( ' El campo Type no puede estar vacio');
        }
        
        if(String.isBlank(c.Prioridad__c)){
            throw new IllegalArgumentException( ' El campo Prioridad no puede estar vacio');
        }
        
        try {
            insert c ;
            
        } catch (DmlException e) {
            system.debug( 'Error al crear el case' + e.getMessage());
        }
        return c;
    }
    
    public static case ObtenerCasoPorId(Id caseId) {
        try {
            Case c = [SELECT Id, Subject, Status, Type, Prioridad__c FROM Case WHERE Id = :caseId LIMIT 1];  
            return c;
        } catch (Exception e) {
            throw new IllegalArgumentException('No se encontró un Case con Id: ' + caseId);
        }
    }
    
    
    
    public static Case actualizarCaso(String caseId, Case updates) {
        // si no tienes permiso y tratas de actualizar el campo lanza error

        if (!Schema.sObjectType.Case.fields.Subject.isUpdateable() && updates.Subject != null) {
            throw new SecurityException('No puedes actualizar el campo Subject');
        }
       //  salta la exceptcion si esta vacio y el updates.subject no esta nulo?
        if (updates.Subject != null && String.isBlank(updates.Subject)) {
            throw new IllegalArgumentException('El campo Subject no puede estar vacío');
        }

        if (!Schema.sObjectType.Case.fields.Status.isUpdateable() && updates.Status != null) {
            throw new SecurityException('No puedes actualizar el campo Status');
        }
        if (updates.Status != null && String.isBlank(updates.Status)) {
            throw new IllegalArgumentException('El campo Status no puede estar vacío');
        }

        if (!Schema.sObjectType.Case.fields.Type.isUpdateable() && updates.Type != null) {
            throw new SecurityException('No puedes actualizar el campo Type');
        }
        if (updates.Type != null && String.isBlank(updates.Type)) {
            throw new IllegalArgumentException('El campo Type no puede estar vacío');
        }

        if (!Schema.sObjectType.Case.fields.Prioridad__c.isUpdateable() && updates.Prioridad__c != null) {
            throw new SecurityException('No puedes actualizar el campo Prioridad');
        }
        if (updates.Prioridad__c != null && String.isBlank(updates.Prioridad__c)) {
            throw new IllegalArgumentException('El campo Prioridad no puede estar vacío');
        }

        updates.Id = caseId;  //estos campos que voy actualizar , corresponden al  id (caseId) que me pasan
        update updates;

        return [
            SELECT Id, Subject, Status, Priority, Origin, Type, Prioridad__c
            FROM Case
            WHERE Id = :caseId
            LIMIT 1
        ];
    }

    
    public static void eliminarCaso(String caseId) {
        if (String.isBlank(caseId)) {
            throw new IllegalArgumentException('El Id del Case es obligatorio');
        }
        
        Case existente;
        try {
            existente = [  //hago un select id porque en salesforce tengo que hacer un deelete de un sobject que tenga el id
                SELECT Id
                FROM Case
                WHERE Id = :caseId
                LIMIT 1
            ];
        } catch (QueryException e) {
            throw new IllegalArgumentException('No se encontró un Case con Id: ' + caseId);
        }
        
        try {
            delete existente;
        } catch (DmlException e) {
            throw new IllegalArgumentException('Error al eliminar el Case: ' + caseId);
        }
    }
}