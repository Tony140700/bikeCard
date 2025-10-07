/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 10-06-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
    @isTest
    public class CaseControllerTest {
        
       
        private static Case generarCasoValido() {     // Método para crear un Case válido de prueba
            return new Case(
                Subject = 'Prueba de Test',
            Status = 'New',
            Origin = 'Phone',
            Prioridad__c = 'Alta',
            Type = 'Structural'
                );
        }
        
        @isTest
        static void testCrearCasoExito() {
            Test.startTest();
            RestRequest req = new RestRequest();  //  simular una peticion REST
            RestResponse res = new RestResponse();  º//  simular una respuesta REST
            
            req.requestUri = '/services/apexrest/case';
            req.httpMethod = 'POST';
            req.requestBody = Blob.valueOf('{"Subject":"Caso Test","Status":"New","Origin":"Phone","Prioridad__c":"Alta","Type":"Structural"}');
            
            RestContext.request = req;  //cuando el controller se ejecute, usa esta request y guarda la respuesta aquí
            RestContext.response = res;
            
            Case creado = CaseController.doPost();
            
            Test.stopTest();
            
            System.assertNotEquals(null, creado.Id, 'El Case debería haberse creado');  //  el id no deberia ser nulo
            System.assertEquals(201, RestContext.response.statusCode, 'Debería devolver 201 Created');  //  el codigo de respuesta deberia ser 201
        }
        
        
        
        @isTest
        static void testObtenerCasoExito() {
            // Crear un caso antes de probar el GET
            Case c = generarCasoValido();
            insert c;
            
            Test.startTest();
            RestRequest req = new RestRequest();  //  simular una peticion REST
            RestResponse res = new RestResponse();  //  simular una respuesta REST
            
            req.requestUri = '/services/apexrest/case/' + c.Id;  //  la uri incluye el id del case que quiero obtener
            req.httpMethod = 'GET';
            
            RestContext.request = req;   //cuando el controller se ejecute, usa esta request y guarda la respuesta aquí
            RestContext.response = res;
            
            Case obtenido = CaseController.doGet();  
            
            Test.stopTest();
            
            System.assertEquals(c.Id, obtenido.Id, 'El ID debe coincidir');  //  el id del case obtenido debe coincidir con el que he creado
            System.assertEquals(200, RestContext.response.statusCode, 'Debe devolver 200 OK');  //  el codigo de respuesta debe ser 200
        }
        
        
        @isTest
        static void testActualizarCasoExito() {
            
            Case c = generarCasoValido();
            insert c;
            
            Test.startTest();
            RestRequest req = new RestRequest();  //  simular una peticion REST
            RestResponse res = new RestResponse();  //  simular una respuesta REST
            
            req.requestUri = '/services/apexrest/case/' + c.Id;
            req.httpMethod = 'PATCH';
            req.requestBody = Blob.valueOf('{"Subject":"Asunto Actualizado"}');
            
            RestContext.request = req;   //cuando el controller se ejecute, usa esta request y guarda la respuesta aquí
            RestContext.response = res;
            
            Case actualizado = CaseController.doPatch();
            
            Test.stopTest();
            
            System.assertEquals('Asunto Actualizado', actualizado.Subject, 'El Subject debería haberse actualizado');  //  el subject del case actualizado debe ser el nuevo
            System.assertEquals(200, RestContext.response.statusCode, 'Debe devolver 200 OK');  //  el codigo de respuesta debe ser 200
        }
        
        @isTest
        static void testEliminarCasoExito() {
           
            Case c = generarCasoValido();
            insert c;
            
            Test.startTest();
            RestRequest req = new RestRequest();  //  simular una peticion REST
            RestResponse res = new RestResponse();  //  simular una respuesta REST
            
            req.requestUri = '/services/apexrest/case/' + c.Id;
            req.httpMethod = 'DELETE';
            
            RestContext.request = req;   //cuando el controller se ejecute, usa esta request y guarda la respuesta aquí
            RestContext.response = res;
            
            CaseController.doDelete();
            
            Test.stopTest();
            
            System.assertEquals(204, RestContext.response.statusCode, 'Debe devolver 204 No Content');  //  el codigo de respuesta debe ser 204
            
          
           Case borrado = [SELECT Id, IsDeleted FROM Case WHERE Id = :c.Id LIMIT 1 ALL ROWS];  //  ALL ROWS puedor ver los registros borrados

            System.assertEquals(true, borrado.IsDeleted, 'El caso debería estar borrado');  //  el campo IsDeleted del case borrado debe ser true
        }
    }
    
