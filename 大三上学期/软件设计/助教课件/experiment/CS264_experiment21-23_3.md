# AddExpression
```java
public class AddExpression implements Expression {  
    private Expression firstOperand;  
    private Expression secondOperand;  
  
    public AddExpression(Expression first, Expression second) {  
        this.firstOperand = first;  
        this.secondOperand = second;  
    }  
  
    @Override  
    public ComplexNumber interpret() {  
        return firstOperand.interpret().add(secondOperand.interpret());  
    }  
}
```

# ComplexNumber
```java
public class ComplexNumber {  
    private double real;  
    private double imaginary;  
  
    public ComplexNumber(double real, double imaginary) {  
        this.real = real;  
        this.imaginary = imaginary;  
    }  
  
    public ComplexNumber add(ComplexNumber other) {  
        return new ComplexNumber(this.real + other.real, this.imaginary + other.imaginary);  
    }  
  
    public ComplexNumber subtract(ComplexNumber other) {  
        return new ComplexNumber(this.real - other.real, this.imaginary - other.imaginary);  
    }  
  
    @Override  
    public String toString() {  
        return "(" + real + (imaginary < 0 ? " - " : " + ") + Math.abs(imaginary) + "i)";  
    }  
}
```

# ComplexNumberExpression
```java
public class ComplexNumberExpression implements Expression {  
    private ComplexNumber number;  
  
    public ComplexNumberExpression(ComplexNumber number) {  
        this.number = number;  
    }  
  
    @Override  
    public ComplexNumber interpret() {  
        return number;  
    }  
}
```

# Expression
```java
public interface Expression {  
    ComplexNumber interpret();  
}
```

# SubtractExpression
```java
public class SubtractExpression implements Expression {  
    private Expression firstOperand;  
    private Expression secondOperand;  
  
    public SubtractExpression(Expression first, Expression second) {  
        this.firstOperand = first;  
        this.secondOperand = second;  
    }  
  
    @Override  
    public ComplexNumber interpret() {  
        return firstOperand.interpret().subtract(secondOperand.interpret());  
    }  
}
```

# Test
```java
public class Test {  
    public static void main(String[] args) {  
        // (1 + 2i) + (3 + 4i)  
        Expression addExpr = new AddExpression(  
                new ComplexNumberExpression(new ComplexNumber(1, 2)),  
                new ComplexNumberExpression(new ComplexNumber(3, 4))  
        );  
  
        // (5 + 6i) - (2 + 1i)  
        Expression subtractExpr = new SubtractExpression(  
                new ComplexNumberExpression(new ComplexNumber(5, 6)),  
                new ComplexNumberExpression(new ComplexNumber(2, 1))  
        );  
  
        ComplexNumber resultAdd = addExpr.interpret();  
        ComplexNumber resultSubtract = subtractExpr.interpret();  
  
        System.out.println("(1 + 2i) + (3 + 4i) = " + resultAdd);  
        System.out.println("(5 + 6i) - (2 + 1i) = " + resultSubtract);  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240109210403.png)
