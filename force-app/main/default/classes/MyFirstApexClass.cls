public class MyFirstApexClass {
    
    public static integer Addition(integer a,integer b)
    {
        integer c;
        c=a+b;
        return c;
    }
    public static integer Subtraction(integer a, integer b)
    {
        integer d;
        d=a-b;
        return d;
    }
    public static integer Multiplication(integer a, integer b)
    {
        integer f;
        f=a*b;
        return f;
    }
    public static integer Division(integer a, integer b)
    {
        integer g;
        g=a/b;
        return g;
    }
    public static integer MyString(string str)
    {
        integer s=str.length();
        return s;
    }
    public static void myMethod()
    {
        system.debug('I just got executed');
    }
    
}