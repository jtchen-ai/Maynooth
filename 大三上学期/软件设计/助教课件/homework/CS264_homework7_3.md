![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231022010929.png)


# Circle
```java
class Circle implements Shape {  
    @Override  
    public void draw() {  
        System.out.println("draw circle");  
    }  
}
```

# CircleFill
```java
class CircleFill extends Decorator {  
    public CircleFill(Shape decoratedShape) {  
        super(decoratedShape);  
    }  
  
    public void setEdgeFill() {  
        System.out.println("filled color");  
    }  
  
    @Override  
    public void draw() {  
        decoratedShape.draw();  
        setEdgeFill();  
    }  
}
```

# Decorator
```java
abstract class Decorator implements Shape {  
    protected Shape decoratedShape;  
  
    public Decorator(Shape decoratedShape) {  
        this.decoratedShape = decoratedShape;  
    }  
  
    @Override  
    public void draw() {  
        decoratedShape.draw();  
    }  
}
```

# Degefill
```java
class Degefill extends Decorator {  
    public Degefill(Shape decoratedShape) {  
        super(decoratedShape);  
    }  
  
    public void setEdgeColor() {  
        System.out.println("shade edges");  
    }  
  
    @Override  
    public void draw() {  
        decoratedShape.draw();  
        setEdgeColor();  
    }  
}
```

# Shape
```java
interface Shape {  
    void draw();  
}
```

# Test
```java
public class Test {  
    public static void main(String[] args) {  
        Shape circle = new Circle();  
  
        Shape edgeFilledCircle = new Degefill(circle);  
  
        Shape circleWithFill = new CircleFill(circle);  
  
        Shape edgeAndFillCircle = new CircleFill(new Degefill(circle));  
  
        System.out.println("***circle:");  
        circle.draw();  
  
        System.out.println("\n***shade edges:");  
        edgeFilledCircle.draw();  
  
        System.out.println("\n***filled color:");  
        circleWithFill.draw();  
  
        System.out.println("\n***both:");  
        edgeAndFillCircle.draw();  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231022010909.png)
