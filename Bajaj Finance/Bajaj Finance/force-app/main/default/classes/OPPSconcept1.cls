// oops concept
public class OPPSconcept1 {
    
    public static void main(){
        Pen pen1 = new Pen();  
        pen1.color = 'blue';  
        pen1.type = 'gelpen';
        pen1.write();
        
        Pen pen2 = new Pen();  
        pen2.color = 'black';  
        pen2.type = 'gelpen';
        pen2.write();       
        
        pen1.printColor();
        pen2.printColor();
    }
    
}