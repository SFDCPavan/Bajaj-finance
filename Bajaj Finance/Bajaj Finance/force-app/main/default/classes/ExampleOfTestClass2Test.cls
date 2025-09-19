@istest
public class ExampleOfTestClass2Test {
    @istest
    public static void TestUpdatedValue(){
    	ExampleOfTestClass2 EOT = new ExampleOfTestClass2();
        EOT.TimeOfFee = 'latefee';
        EOT.UpdateValue();
        
        system.assertEquals('Hot', EOT.Rating);
        system.assertEquals('public', EOT.ownership);
        
        
        EOT.TimeOfFee = 'latefeedown';
        EOT.UpdateValue();
        system.assertEquals('cool', EOT.Rating);
        system.assertEquals('private', EOT.ownership);
        
        EOT.TimeOfFee = '' ;
        EOT.UpdateValue();
        system.assertEquals('cooldown', EOT.Rating);
        system.assertEquals('protected', EOT.ownership);  
        
        
    }
}