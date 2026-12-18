public class PletraList {
    //1)	Print a table of any number passed in parameter.
    // Function Call PletraPractice.multiplication(5);
    public static void multiplication(Integer a){
        integer result;
        System.debug('Table of '+a);
        for(integer i= 1;i<=10;i++){
        result = a*i;
        System.debug(+a +'*'+i+'='+result);
        }
    }
    
//2)	Add data to list from number 1 to 100    
    
    public static void myList(){
    List<Integer> myInt = new List<Integer>();
    for(Integer i=1;i<=100;i++){
        myInt.add(i);
       }
        system.debug('myInt has --->'+myInt);
    }

/*	Print all even number 
	Print all odd numbers from 1 to 100.    */
	//PletraList.oddandEvenumber();
    public static void oddandEvenumber(){
        List <Integer> even = new List<Integer>();
        List <Integer> odd = new List<Integer>();
        for(integer i=0;i<=100;i++){
        if(0==math.mod(i, 2))
        even.add(i);
        else
        odd.add(i);
        }
        System.debug('Even Numbers are : '+even);
        System.debug('Odd Numbers are : '+odd);
}
//3)	Take any string and remove all the spaces in it.

    public static void removeSpace(String a){
        String b = a.deleteWhitespace();
        system.debug('Before String : '+a);
        system.debug('After String : '+b);
    }
//4)	Take any string(Sentences) & Count every letters in words in that sentence.

    public static void countChar(String a){
        String b = a.deleteWhitespace();
        system.debug('String lenght: '+b.length());
        
    }
 
}