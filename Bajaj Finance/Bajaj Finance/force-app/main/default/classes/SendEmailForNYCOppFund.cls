public class SendEmailForNYCOppFund {  
    Public static Boolean flag = false;  
    
    public static void sendEmail(){
       // if(!flag){
            
            Set<Id> ConId = new Set<Id>();
            flag = true;  
            List<Messaging.SingleEmailMessage> mails = new List<Messaging.SingleEmailMessage>();
            
            //EmailTemplate temp = [Select id, name from emailtemplate where Name = 'Business Stard Date Error' limit 1];
            //system.debug('EmailTemplate'+ temp);
            //OrgWideEmailAddress orgWideEmailAddress = [SELECT Id FROM OrgWideEmailAddress WHERE Address = 'loans@ascendus.org' Limit 1];   
            
            
             String subject = 'Attendance and Punctuality Reminder';
        String body = 'Dear Pavan,\n\nWe have noticed that you have been consistently arriving late to the office after the designated start time of 10 am. This impacts both your work and the overall team performance.\n\nPunctuality is crucial for maintaining a productive work environment. We kindly request that you make a sincere effort to prioritize punctuality moving forward. Continued tardiness may have implications for job security, including the possibility of termination.\n\nPlease address this issue promptly and ensure timely arrival at the office. If you have any concerns, feel free to discuss them with your supervisor or the HR department.\n\nThank you for your attention to this matter.\n\nBest regards,\n\nRahul C,\n\ncontact 8700023423,\n\nHR Finexus';

       
            for(Contact con : [Select id,Email,AccountId from Contact where Id = '003IW0000004bZ9YAI']){
                
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage(); 
                //mail.setOrgWideEmailAddressId(orgWideEmailAddress.Id);
                mail.setTargetObjectId(con.Id);
               mail.setSubject(subject);
        		mail.setPlainTextBody(body); 
        //email.setReplyTo(senderEmail);
                mail.setToAddresses(new String[] {con.Email});
                
                if(Con.AccountId != null){
                mail.setWhatId(Con.AccountId);
                }
                mails.add(mail);
            }
            if(!test.isRunningTest()){
                if(!mails.isEmpty()){   
                    Messaging.SendEmail(mails);
                    
                }      
           // }
            
        }
    }
}