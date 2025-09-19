trigger ContactTrigger on Contact (after insert, after update, after delete) {
    
    /*
    set<Id>AccountIdToUpdate = new set<Id>();
    
    if(trigger.isinsert || trigger.isupdate ){
        for(Contact con : trigger.new){
            if(con.AccountId != null){
                AccountIdToUpdate.add(con.AccountId);
            }
        }
    //
    }
    
    if(trigger.isdelete){
        for(Contact con : trigger.old){
             if(con.AccountId != null){
                AccountIdToUpdate.add(con.AccountId);
            }
        }
    }
    
    if(!AccountIdToUpdate.Isempty()){
        RollupSummaryClass.updateRollupFieldOnAcc(AccountIdToUpdate);
    }*/
}