/**
* @File Name : Sendmailjob.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : January 23, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | January 23, 2025 |   | Initial Version
**/

public class Sendmailjob implements Database.batchable <sobject>{

	public Database.QueryLocator start(Database.batchablecontext bc){

		string query = 'select id from contact';
		return database.getQueryLocator(query);
	}
	public void execute(database.batchablecontext bc, list<contact>lstcon){


	}
	public void finish(database.batchablecontext bc){

	}

}