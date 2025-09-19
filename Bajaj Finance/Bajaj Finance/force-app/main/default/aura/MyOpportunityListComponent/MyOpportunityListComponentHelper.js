({
	fetchOppHelper : function(searchVal,component) {
        
        component.set("v.columnToDisplay",[
            { label: "Opportunity Name", fieldName: "Name", type: "text"},
            { label: "Amount", fieldName: "Amount", type: "currency"},
            { label: "Close Date", fieldName: "CloseDate", type: "date"},
        ]);
            
            //creating action
            var action = component.get("c.fetchOpportunity");
            
            action.setParams({
            "SearchKeyword": searchVal
            });
            
            //calling server side method
            
            action.setCallBack(this,function(response){
            
            var state = response.getstate();
            if(state === "SUCCESS"){
            component.set("v.lstOpportunity", response.getReturnValue());
            }else{
            alert("An error occured while fetching data");
            }
            
            });
		$A.enqueueAction(action);
	}
})