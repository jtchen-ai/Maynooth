**Use an interpreter pattern to implement the addition and subtraction rules of two integers**

# code
## AddExpression
```java
class AddExpression implements Expression {  
    private Expression firstExpression, secondExpression;  
  
    public AddExpression(Expression firstExpression, Expression secondExpression) {  
        this.firstExpression = firstExpression;  
        this.secondExpression = secondExpression;  
    }  
  
    @Override  
    public int interpret() {  
        return firstExpression.interpret() + secondExpression.interpret();  
    }  
}
```

## Expression
```java
interface Expression {  
    int interpret();  
}
```

## InterpreterClient
```java
public class InterpreterClient {  
    public static void main(String[] args) {  
        Expression expr1 = new NumberExpression(5);  
        Expression expr2 = new NumberExpression(3);  
  
        Expression add = new AddExpression(expr1, expr2);  
        System.out.println("5 + 3 = " + add.interpret());  
  
        Expression subtract = new SubtractExpression(expr1, expr2);  
        System.out.println("5 - 3 = " + subtract.interpret());  
    }  
}
```

## NumberExpression
```java
class NumberExpression implements Expression {  
    private int number;  
  
    public NumberExpression(int number) {  
        this.number = number;  
    }  
  
    public NumberExpression(String number) {  
        this.number = Integer.parseInt(number);  
    }  
  
    @Override  
    public int interpret() {  
        return number;  
    }  
}
```

## SubtractExpression
```java
class SubtractExpression implements Expression {  
    private Expression firstExpression, secondExpression;  
  
    public SubtractExpression(Expression firstExpression, Expression secondExpression) {  
        this.firstExpression = firstExpression;  
        this.secondExpression = secondExpression;  
    }  
  
    @Override  
    public int interpret() {  
        return firstExpression.interpret() - secondExpression.interpret();  
    }  
}
```


# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231222215500.png)
