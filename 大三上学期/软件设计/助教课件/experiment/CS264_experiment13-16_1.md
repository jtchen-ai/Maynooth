# experiment13_1Test
```java
package CS370.experiment13;  
  
public class experiment13_1Test {  
  
   public static void main(String[] args) {  
  
      Visitor visitor_ps = new PS();  
      Visitor visitor_test = new Test();  
      Programmer programmer = new Programmer();  
      programmer.acceptVisitor(visitor_ps);  
      programmer.acceptVisitor(visitor_test);  
   }  
  
}
```

# Programmer
```java
package CS370.experiment13;  
  
public class Programmer implements Staff{  
   private final String MyPSAuthority;  
   private final String MyTestAuthority;  
  
   public Programmer()   
   {  
      MyPSAuthority = "Ps:Not Valid";  
      MyTestAuthority = "Test:Not Valid";  
   }  
   public String getMyPSAuthority() {  
      return MyPSAuthority;  
   }  
   public String getMyTestAuthority() {  
      return MyTestAuthority;  
   }  
     
   public void acceptVisitor(Visitor visitor) {  
      visitor.visit(this);  
   }  
  
}
```

# PS
```java
package CS370.experiment13;  
  
public class PS implements Visitor{  
   public void visit(Programmer programmerObject) {  
      System.out.println("******** PS Permission verification starts ********");  
  
      System.out.println("Current PS Authority: "+ programmerObject.getMyPSAuthority());  
      System.out.println("Current Test Authority: "+ programmerObject.getMyTestAuthority());  
      System.out.println("--------------------------");  
  
      System.out.println("Visitor will make it pass in PS.");  
      System.out.println("Current PS Authority: "+ programmerObject.getMyPSAuthority()+" became valid.");  
      System.out.println("Current Test Authority: "+ programmerObject.getMyTestAuthority()+"\n");  
  
}  
  
}
```

# Staff
```java
package CS370.experiment13;  
  
public interface Staff {  
  
  void acceptVisitor(Visitor visitor);  
}
```

# Test
```java
package CS370.experiment13;  
  
public class Test implements Visitor{  
   public void visit(Programmer programmerObject) {  
      System.out.println("******** Test Permission verification starts ********");  
  
      System.out.println("Current Test Authority: "+ programmerObject.getMyTestAuthority());  
      System.out.println("Current PS Authority: "+ programmerObject.getMyPSAuthority());  
      System.out.println("--------------------------");  
  
      System.out.println("Visitor will make it pass in Test.");  
      System.out.println("Current Test Authority: "+ programmerObject.getMyTestAuthority()+" became valid.");  
      System.out.println("Current PS Authority: "+ programmerObject.getMyPSAuthority()+"\n");  
  
}  
}
```

# Visitor
```java
package CS370.experiment13;  
  
public interface Visitor {  
   void visit(Programmer programmerObject) ;  
}
```


# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231228055804.png)
