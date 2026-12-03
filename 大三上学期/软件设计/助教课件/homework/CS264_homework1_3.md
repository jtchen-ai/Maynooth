# question

Please write a Saler class based on the Singleton pattern modeled by eager initialization. Write two member functions addSales() and getSales() to add or get the sales. Write a Test class to obtain two Saler objects and test the two member functions

```java
package designPatterns.CS264.homework1;  
  
class Saler  
{  
    //Early initialization  
    private static final Saler captain = new Saler();  
    private int sales=0;  
    //We make the constructor private to prevent the use of "new"  
    private Saler()  
    {  
        sales = 0;  
        System.out.println("A Saler is created");  
    }  
  
    public static Saler getSaler()  
    {  
        System.out.println("You have a Saler");  
        return captain;  
    }  
  
    public int getSales() {  
        return sales;  
    }  
  
    public void  addSales(int num){  
        sales=sales+num;  
    }  
}
```

```java
package designPatterns.CS264.homework1;  
  
public class Test {  
    public static void main(String[] args) {  
        Saler saler1= Saler.getSaler();  
        Saler saler2= Saler.getSaler();  
  
        saler1.addSales(5);  
        saler2.addSales(10);  
  
        System.out.println("Saler1's sales is "+saler1.getSales());  
        System.out.println("Saler2's sales is "+saler2.getSales());  
    }  
}
```

output

A Saler is created
You have a Saler
You have a Saler
Saler1's sales is 15
Saler2's sales is 15