public class MainClass {
    public static void isPositive(Integer num) {
        if (num > 5 && num < 50) {
            system.debug('f');
        } else if(num > 50 && num < 100) {
            system.debug('s');
        }
        else if(num > 100 && num < 250){
            system.debug('a');
            
        } else if(num > 2500 && num < 1200){
            system.debug('x');
        }      
    }
}