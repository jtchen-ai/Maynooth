Use Singleton pattern to write a IdentityCardNo class with a getIdentityCardNo() function to get a unique ID number for a person. Write a Test class to test IdentityCardNo class. (please use <font color="#2dc26b">lazy initialization</font>)

```java
package designPatterns.CS264.experiment1.question2;  
  
public class IdentityCardNo {  
    private static IdentityCardNo record;  
    private int id = 0;  
  
    //We make the constructor private to prevent the use of "new"  
    private IdentityCardNo() {  
        id = 0;  
        System.out.println("A IdentityCardNo is created");  
    }  
  
    public static IdentityCardNo getIdentityCardNo() {  
        //lazy initialization  
        if (record == null) {  
            record = new IdentityCardNo();  
            System.out.println("New IdentityCardNo has been created");  
        }else {  
            System.out.println("IdentityCardNo has already been creaeted");  
        }  
  
        return record;  
    }  
  
    public int getId() {  
        return ++id;  
    }  
}
```

```java
package designPatterns.CS264.experiment1.question2;  
  
import designPatterns.CS264.experiment1.question1.Generator;  
  
public class Test {  
    public static void main(String[] args) {  
        IdentityCardNo id1= IdentityCardNo.getIdentityCardNo();  
        IdentityCardNo id2= IdentityCardNo.getIdentityCardNo();  
  
        System.out.println("id1's id is "+id1.getId());  
        System.out.println("id2's id is "+id2.getId());  
    }  
}
```

result:
A IdentityCardNo is created
New IdentityCardNo has been created
IdentityCardNo has already been creaeted
id1's id is 1
id2's id is 2