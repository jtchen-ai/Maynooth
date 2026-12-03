# Context
```java
package CS370.experiment15;  
  
public class Context {  
  
   public int num1;  
   public int num2;  
   public int num3;  
   private Strategy strategy;  
  
    public Context(Strategy strategy) {  
        this.strategy = strategy;  
    }  
  
   public Context(int num1,int num2,int num3) {  
      this.num1 = num1;  
      this.num2 = num2;  
      this.num3 = num3;  
   }  
   public void showOperation(int num1, int num2,int num3) {  
      strategy.doOperation(num1, num2, num3);  
   }  
}
```

# OperationAdd
```java
package CS370.experiment15;  
  
public class OperationAdd implements Strategy  
{  
  
   public void doOperation(int num1,int num2,int num3) {  
      System.out.print("Result of addition: ");  
      System.out.println(num1+num2+num3);  
   }  
}
```

# OperationMultiple
```java
package CS370.experiment15;  
  
public class OperationMultiple implements Strategy  
{  
  
   public void doOperation(int num1,int num2,int num3) {  
      System.out.print("Result of multiply: ");  
      System.out.println(num1*num2*num3);  
   }  
}
```

# OperationSubtract
```java
package CS370.experiment15;  
  
public class OperationSubtract implements Strategy  
{  
  
   public void doOperation(int num1,int num2,int num3) {  
      System.out.print("Result of subtraction: ");  
      System.out.println(num1-num2-num3);  
   }  
}
```

# Strategy
```java
package CS370.experiment15;  
  
public interface Strategy {  
  
       public void doOperation(int num1, int num2, int num3);  
   }
```

# Test
```java
package CS370.experiment15;  
  
public class Test {  
  
   public static void main(String[] args) {  
      Strategy addStrategy = new OperationAdd();  
        Strategy multiplyStrategy = new OperationMultiple();  
        Strategy subtractStrategy = new OperationSubtract();  
  
        // Create context with different strategies  
        Context addContext = new Context(addStrategy);  
        Context multiplyContext = new Context(multiplyStrategy);  
        Context subtractContext = new Context(subtractStrategy);  
        // Use different strategies to perform operations  
        addContext.showOperation(5, 3, 2);  
        multiplyContext.showOperation(2, 4, 3);  
        subtractContext.showOperation(10, 4, 2);  
  
   }  
  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231228060426.png)
