Use Singleton pattern to write a Generator class with a getID() function to generate unique identity (ID) for records(which means that each record has a unique id) in a database. Write a Test class to test the Generator class.(please use<font color="#2dc26b"> eager initialization</font>)

```java
package designPatterns.CS264.experiment1.question1;  
  
  
public class Generator{  
    //Early initialization  
    private static final Generator record = new Generator();  
    private int id=0;  
    //We make the constructor private to prevent the use of "new"  
    private Generator()  
    {  
        id = 0;  
        System.out.println("A record is created");  
    }  
  
    public static Generator getGenator()  
    {  
        System.out.println("You have a record");  
        return record;  
    }  
  
    public int getId() {  
        return ++id;  
    }  
}
```

```java
package designPatterns.CS264.experiment1.question1;  
  
import designPatterns.CS264.experiment1.question1.Generator;  
  
public class Test {  
    public static void main(String[] args) {  
        Generator record1= Generator.getGenator();  
        Generator record2= Generator.getGenator();  
  
        System.out.println("Record1's id is "+record1.getId());  
        System.out.println("Record2's id is "+record2.getId());  
    }  
}
```
result:
A record is created
You have a record
You have a record
Record1's id is 1
Record2's id is 2