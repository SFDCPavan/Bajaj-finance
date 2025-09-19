@istest
public class ExampleOfTestClass1Test {
	@istest
    static void Testinvoke(){
        ExampleOfTestClass1 EOT = new ExampleOfTestClass1();
        EOT.invoke();
        
        system.assertEquals('sam', EOT.name);
        
        EOT.call();
        
        system.assertEquals('praven',EOT.name); 
        system.assertEquals('Ban',EOT.city);
       }
    
    
      
}