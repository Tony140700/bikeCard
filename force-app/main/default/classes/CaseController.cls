/**
 * @Name CaseServiceManager
 * @author Antonio Lugones <tony.lugones00@gmail.com>
 * @version 1.0
 * @since 1.0
 * @description:
 *
 *crear el campo personalizado
 */





@RestResource(urlMapping='/case/*')


global with sharing class CaseController {
    
    
    @HttpPost
    global static Case doPost(){
        RestRequest req = RestContext.request;   //representa la peticion que llega al servicio
        RestResponse res = RestContext.response;  // representa la respuesta que se va a enviar al cliente
        
        if(!Schema.sObjectType.Case.isCreateable()){
            res.statusCode = 403;
            throw new SecurityException('No tiene permisos para crear Cases');
        }
        
        
        Case c = (Case)JSON.deserialize(req.requestBody.toString(),  Case.class);  // deserializar el cuerpo de la peticion a un objeto de tipo Case y
        
        res.statusCode = 201;
        res.responseBody = Blob.valueOf('Case creado con exito');
        return CaseService.CrearCaso(c);
        
    }
    
    
    @HttpGet
    global static Case doGet(){
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        if(!Schema.sObjectType.Case.isAccessible()){
            res.statusCode = 403;
            throw new SecurityException('No tiene permisos para leer Cases');
        }
        
        
        String caseId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        
        res.statusCode = 200;
        res.responseBody = Blob.valueOf('Case obtenido con exito');
        return CaseService.ObtenerCasoPorId(caseId);
        
        
    }
    
    @HttpPatch
    global static Case doPatch(){
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        if(!Schema.sObjectType.Case.isUpdateable()){
            res.statusCode = 403;
            throw new SecurityException('No tiene permisos para actualizar Cases');
            
        }
        
        String caseId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        Case updates = (Case)JSON.deserialize(req.requestBody.toString(),  Case.class);
        
        res.statusCode = 200;
        res.responseBody = Blob.valueOf('Case actualizado con exito');
        return CaseService.actualizarCaso(caseId, updates);
        
        
    }
    @HttpDelete
    global static void doDelete(){
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        if(!Schema.sObjectType.Case.isDeletable()){
            res.statusCode = 403;
            throw new SecurityException('No tiene permisos para eliminar Cases');
            
        }
        
        String caseId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        CaseService.eliminarCaso(caseId);
        res.statusCode = 204;
        res.responseBody = Blob.valueOf('Case eliminado con exito');
    }
}