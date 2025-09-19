public class ExampleOfSceheduleTestclass implements Schedulable {
    
    public void execute(Schedulablecontext bc){
        List<Account>lstacc = [Select id from Account];
        delete lstacc;	
    }

}