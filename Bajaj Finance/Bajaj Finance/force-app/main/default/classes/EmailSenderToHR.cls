//EmailSenderToHR 
public class EmailSenderToHR {
    public static void sendEmail() {
        
        //OrgWideEmailAddress orgWideEmailAddress = [SELECT Id FROM OrgWideEmailAddress WHERE Address = 'hr@finexus.com' Limit 1];
        
        String recipientEmail = 'pavan@finexusinc.com';
        String senderEmail = 'hr@finexus.com';
        String subject = 'Attendance and Punctuality Reminder';
        String body = 'Dear Pavan,\n\nWe have noticed that you have been consistently arriving late to the office after the designated start time of 10 am. This impacts both your work and the overall team performance.\n\nPunctuality is crucial for maintaining a productive work environment. We kindly request that you make a sincere effort to prioritize punctuality moving forward. Continued tardiness may have implications for job security, including the possibility of termination.\n\nPlease address this issue promptly and ensure timely arrival at the office. If you have any concerns, feel free to discuss them with your supervisor or the HR department.\n\nThank you for your attention to this matter.\n\nBest regards,\n\nRahul C,\n\ncontact 8700023423,\n\nHR Finexus';

        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setToAddresses(new String[] { recipientEmail });
        //email.setOrgWideEmailAddressId(orgWideEmailAddress.Id);
        email.setSubject(subject);
        email.setPlainTextBody(body);
        email.setReplyTo(senderEmail);
        //email.setSenderDisplayName('HR Department');

        Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[] { email });

        if (results[0].isSuccess()) {
            System.debug('Email sent successfully.');
        } else {
            System.debug('Email failed to send: ' + results[0].getErrors()[0].getMessage());
        }
    }
}