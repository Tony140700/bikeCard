/**
 * @Name CaseServiceManager
 * @author Antonio Lugones <tony.lugones00@gmail.com>
 * @version 1.0
 * @since 1.0
 * @description:
 *
 *crear el campo personalizado
 */
public with sharing class CaseHandler {
    
    //         si no hay dml no hay actualizacion sinno asignacion
    
    public static void onBeforeUpdate (List<Case> Cases , Map<Id,Case> oldMap){
        
        for( Case c : Cases){
            if( oldMap.get(c.Id).Type != c.Type){
                if(c.Type =='Electronic' || c.Type == 'Electrical' ){
                    c.Prioridad__c = 'Alta';
                }else if(c.Type == 'Mechanical' || c.Type == 'Structural'){
                    c.Prioridad__c = 'Media';
                    
                }else if(  c.Type=='Other'){
                    c.Prioridad__c = 'Baja';
                }
            }
            
            
        }
    }
    // cambiar el  nombre del metodo por onBeforeInsert
    public static void onBeforeInsert (List<Case> Cases ){
        
        for( Case c : Cases){
            if(c.Prioridad__c==null){
                c.addError('El campo Prioridad es obligatorio');
            }
        }
    }
    
    public static void onBeforeInsertUpdate(List<Case> Cases , Map<Id,Case> oldMap){
        Set<Id> AccountIds = new Set<Id>();  //   Set de Ids de los Accounts
        
        for (Case c : cases) {           
            if (c.AccountId != null) {   // si el case tiene accountId
                if (oldMap == null || oldMap.get(c.Id).AccountId != c.AccountId) {    //  entra si se esta creando y por lo tanto oldMap es null o si se esta actualizando y el accountId ha cambiado
                    accountIds.add(c.AccountId);          //  añadimos el accountId al set
                }
            }
        }
        map<Id,Account> mapAccount = new map<Id,Account>([SELECT Name FROM Account WHERE Id IN :AccountIds]);  //  de todos los accounts dame el name de los que tengan estos Ids (AccountIds)
        
        for(Case c : Cases){
            if(mapAccount.containsKey(c.AccountId)){   //  si el map contiene el accountId del case
                c.Description = mapAccount.get(c.AccountId).Name;   //  description del case = name del account
            }
            
        }
    }
    
    
    public static void OnAfterDeleteUndelete(List<Case> Cases , String Accion){
        List<Messaging.SingleEmailMessage> mails = new List<Messaging.SingleEmailMessage>();
        Set<Id> OwnerIds = new Set<Id>();   
        for(Case c : Cases){
            if(c.OwnerId!=null){
                OwnerIds.add(c.OwnerId);   //  tenemos el id del owner
            }
        }
        //De todos los usuarios el que tenga el id que coincida con el campo OwnerId
        //de todos los usuarios dame el email de los que tengan estos id (OwnerIds)
        // de todos los usuarios el que tenga el id por ejemplo 123 dame su email
        map<Id,User> mapUser = new map<Id,User>([SELECT Email FROM User WHERE Id IN :OwnerIds]);
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();  //  instanciamos el objeto mail
        for (Case c : Cases) {
            if (mapUser.containsKey(c.OwnerId)) {   //  si el map contiene el ownerId del case
                
                mail.setSubject('Caso ' + accion);  
                mail.setToAddresses(new List<String>{ mapUser.get(c.OwnerId).Email });  //ponemos uan lista porque el metodo setToAddresses pide una lista 
                mail.setPlainTextBody('El caso ' + c.CaseNumber + ' ha sido ' + accion);
                mails.add(mail);
            }
        }
        
        
        if (!mails.isEmpty()) {
            Messaging.sendEmail(mails);
        }
    }
        
}