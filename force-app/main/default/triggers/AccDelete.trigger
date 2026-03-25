trigger AccDelete on Account (before delete) {
    set<Id> accId = new set<Id>();
    For(Account acc : Trigger.old){
        accId.add(acc.Id);
    }
    List<Contact> conList = [SELECT Id FROM Contact WHERE AccountId IN : accId];
   
    If(!conList.isEmpty()){
         for(Account acc : Trigger.old){
        acc.addError('Account have related contacts so,not able to delete');
    }  
    }
}