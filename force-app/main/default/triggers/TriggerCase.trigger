/**
 * @Name CaseServiceManager
 * @author Antonio Lugones <tony.lugones00@gmail.com>
 * @version 1.0
 * @since 1.0
 * @description:
 *
 *crear el campo personalizado
 */




trigger TriggerCase on Case (before insert, before update, after undelete, after delete) {
    
    
    
    
    if(Trigger.isBefore){
        if(Trigger.isInsert){
            CaseHandler.onBeforeInsert(Trigger.new);
            
            
            CaseHandler.onBeforeInsertUpdate(Trigger.new,null);
        }
        
        
        if(Trigger.isUpdate){
            CaseHandler.onBeforeUpdate(Trigger.new,Trigger.oldMap);
            
            
            CaseHandler.onBeforeInsertUpdate(Trigger.new,Trigger.oldMap);
        }
    }
    
    
    if(Trigger.isAfter){
        
        if(Trigger.isUndelete){
            CaseHandler.OnAfterDeleteUndelete(Trigger.new,'restaurado');
        }
        
        
        
        if(Trigger.isDelete){
            CaseHandler.OnAfterDeleteUndelete(Trigger.old,'eliminado');
        }
    }
    
}