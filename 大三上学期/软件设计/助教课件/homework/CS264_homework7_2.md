![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231022005338.png)



# BYD
```java
public class BYD implements Car {  
    @Override  
    public void showComponent() {  
        System.out.println("BYD naked car");  
    }  
}
```

# Car
```java
public interface Car {  
    public void showComponent();  
}
```

# Decorator
```java
public abstract class Decorator implements Car{  
  
    private Car carWrapper;  
  
    public Decorator(Car carWrapper){  
        this.carWrapper = carWrapper;  
    }  
  
    @Override  
    public void showComponent(){  
        carWrapper.showComponent();  
    }  
}
```

# SpecificDecorator
```java
public class SpecificDecorator  extends Decorator {  
  
    public SpecificDecorator(Car car) {  
        super(car);  
    }  
  
    @Override  
    public void showComponent() {  
        super.showComponent();  
        addGPS();  
        addDashCam();  
    }  
  
    private void addGPS() {  
        System.out.println("... adding GPS to the car");  
    }  
  
    private void addDashCam() {  
        System.out.println("... adding dash cam to the car");  
    }  
  
}
```

# Test
```java
public class Test {  
  
    public static void main(String[] args) {  
        Car car = new BYD();  
  
        car = new SpecificDecorator(car);  
        car.showComponent();  
    }  
  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231022005321.png)
