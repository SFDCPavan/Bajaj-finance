public class EBA_LoanwellApiIntegration {  
    public static void upload_CSV(String accountName,String contentType,String objectId,String objectPrefix,String objectType, String objectSubtype, Boolean overrides, Map<String, Object> additionalRecordData){        
        
        String endpoint = 'https://api-dev.loanwell.com/import/account';   // pavan
        
           // EBA_LoanWellIntegrationWrapper setOfWrapper = new EBA_LoanWellIntegrationWrapper();  
            system.debug('EBA Loanwell'); 
                
            Map<String, Object> requestBody = new Map<String, Object>();
            requestBody.put('ebafund', accountName);
            requestBody.put('contentType', contentType);
            requestBody.put('objectId', objectId);
            requestBody.put('objectPrefix', objectPrefix);
            requestBody.put('objectType', objectType);
            requestBody.put('objectSubtype', objectSubtype);
            requestBody.put('overrides', overrides);
            requestBody.put('additionalRecordData', additionalRecordData);

            String jsonBody = JSON.serialize(requestBody);  
            
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endpoint);
            req.setMethod('POST');
            req.setHeader('Content-Type', 'application/json');
            req.setHeader('x-api-key', 'Ln6vs6VwIE39RKMCNXwc49jLd8r6I8Ab6uzNDWEC');
            req.setBody(jsonBody);
            
            Http http = new Http(); 
            HTTPResponse res = http.send(req);
        	system.debug('##Response');
            System.debug('##Response body :: '+res.getBody());
    }
    
 		public static void createcsv(){
                // Query for Account records
                List<Account> accounts = [SELECT Id, Name, AccountNumber, (SELECT Id, FirstName, LastName, Email, Phone FROM Contacts), (SELECT Id, Name, StageName FROM Opportunities) FROM Account];
                
                // Create a list of strings to hold the CSV data
                List<String> csvData = new List<String>();
                
                // Add the header row to the CSV data
                csvData.add('Account Name,Account Number,Contact Name,Contact Email,Contact Phone,Opportunity Id,Opportunity Status');
                
                // Loop through the Account records and their related Contact and Opportunity records and add each record's data to the CSV data
                for (Account acc : accounts) {
                    for (Contact con : acc.Contacts) {
                        for (Opportunity opp : acc.Opportunities) {
                            csvData.add(
                                '"' + acc.Name + '",' +
                                acc.AccountNumber + ',' +
                                '"' + con.FirstName + ' ' + con.LastName + '",' +
                                con.Email + ',' +
                                con.Phone + ',' +
                                opp.Id + ',' +
                                opp.StageName
                            );
                        }
                    }
                }
                
               
                // Create a Blob object from the CSV data
                Blob csvBlob = Blob.valueOf(String.join(csvData, '\n'));
                system.debug('csvBlob  : '+csvBlob);
                
                Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
                Messaging.EmailFileAttachment attach1 = new Messaging.EmailFileAttachment();
                attach1.setFileName('EBA Fund Report.csv'); 
                attach1.setBody(csvBlob);
                message.setFileAttachments(new Messaging.EmailFileAttachment[]{attach1});
                String[] toAddresses = new String[] {'pavan@finexusinc.com'}; 
                    message.setToAddresses(toAddresses); 
                message.setSubject('EBA Loan Fund report');     
                message.setHtmlBody('This csv file contain all loan information will send it to loanwell');
                Messaging.sendEmail(new Messaging.SingleEmailMessage[] { message }); 
            }
     
}    

		/*
 		//getting response like this 
			##Response body :: {"id":"baf8030b-0a11-4579-affb-ba07411683e1",
								"url":"https://loanwell-accounts-upload-bucket-dev.s3.amazonaws.com/helloalice/monthlybalance/Monthly%20Balances%20for%20Client%20A/20230612T111212.csv?AWSAccessKeyId=ASIAZH5OQH22WTFP4ZPC&Content-Type=text%2Fcsv&Expires=1686569232&Signature=552SEihbX1kfpBv2%2FP2wxlg6fWk%3D&X-Amzn-Trace-Id=Root%3D1-6486fd8c-26a007e4595b6cf6622ff345%3BParent%3D591b546606eec3cc%3BSampled%3D0%3BLineage%3
				
			String accountName = 'ebafund';	
            String contentType = 'text/csv' ; 
            String objectId=	'Monthly Balances for Client A';
            String objectPrefix=	'prefixName';
            String objectType='monthlybalance';
            String objectSubtype ='';
            Boolean overrides=false;
            Map<String, Object> additionalRecordData = new Map<String, Object>{
                'organizationId' => '7caece99-3f20-421c-a022-5903e348c48d',
                'organizationName' => 'Client A',
                'status' => 'completed' };
            EBA_LoanwellApiIntegration.upload_CSV(accountName,contentType,objectId,objectPrefix,objectType,objectSubtype,overrides,additionalRecordData);

			
 			*/