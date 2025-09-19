public class ExternalApiHandler {
    public void getResponse(string response){
        
        if(response.contains('error')){
            throw new ThowCustomException('error in response pls check:'+ response);
        }
    }
}