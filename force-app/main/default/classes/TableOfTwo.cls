public class TableOfTwo {
	    
    public static void multiplicationTable(Integer i){
        System.debug('Multiplication table of '+i);
        integer result;
        List<integer> mult = new List<integer>();
        for(integer j=1; j<=10; j++){
            result = i * j;
            mult.add(result);
            
        }
        system.debug(+mult);
    }
}