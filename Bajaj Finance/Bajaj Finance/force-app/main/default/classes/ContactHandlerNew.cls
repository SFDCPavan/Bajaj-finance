public with sharing class ContactHandlerNew {
   public static void updateContact(){

      List<Contact> contactList = [SELECT Id, FirstName, LastName, Email FROM Contact];

      for(Contact con : contactList){
        //get the contact with name pavan
        if(con.FirstName == 'Pavan'){
            con.FirstName = 'Pavan Kumar';
            con.LastName = 'Kumar';
        }

      }
   }
}