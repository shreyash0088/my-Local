//Create a new Apex class called "Calculator" with a method called "addNumbers" that takes 
//two integer parameters and returns their sum. Test the method by calling it with sample values.
public class Calculator {
    public static integer addNumbers(Integer a, Integer b){
      //  Integer a = 10;
      //  Integer b= 20;
        Integer c = a + b;          
        system.debug(c);
       return(c);
  
    }
}