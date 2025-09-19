public class ExampleOfTestClass2 {
		public string TimeOfFee;
     	public string Rating;
    	public string ownership;
    
    public void UpdateValue(){
        if(TimeOfFee == 'latefee'){
            Rating = 'Hot';
            ownership = 'public';
        }else if(TimeOfFee == 'latefeedown'){
           Rating = 'cool';  
           ownership = 'private'; 
        }else {
           Rating = 'cooldown';  
           ownership = 'protected'; 
        }
          
    }
}