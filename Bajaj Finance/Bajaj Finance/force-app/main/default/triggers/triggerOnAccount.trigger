trigger triggerOnAccount on Account (before update) {
  
    if(Trigger.isbefore && Trigger.isupdate){
        UpdateIndustryOnAcc.updateindustry(trigger.new); 
    } 
}