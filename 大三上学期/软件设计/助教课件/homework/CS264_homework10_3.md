**Create a Vehicle interface according to the Flyweight pattern. Since this interface is the return type of a factory method, we need to make sure to expose all the relevant methods: start(), stop(), getColor(). Next up, create a Car class as a concrete Vehicle. The car implements all the methods of the Vehicle interface. As for its state, it should have an engine and a color field. Finally, you need to create the VehicleFactory, the factory only creates one vehicle per color.**

# Car
```java
// Concrete Car class implementing the Vehicle interface  
public class Car implements Vehicle {  
    private String color;  
    private String engine;  
  
    public Car(String color) {  
        this.color = color;  
        this.engine = "Petrol Engine"; // Default engine type  
    }  
  
    @Override  
    public void start() {  
        System.out.println("Starting the " + color + " car with a " + engine);  
    }  
  
    @Override  
    public void stop() {  
        System.out.println("Stopping the " + color + " car with a " + engine);  
    }  
  
    @Override  
    public String getColor() {  
        return color;  
    }  
}
```

# Main
```java
// Example usage  
public class Main {  
    public static void main(String[] args) {  
        VehicleFactory factory = new VehicleFactory();  
  
        Vehicle redCar1 = factory.getCar("Red");  
        Vehicle redCar2 = factory.getCar("Red"); // Returns the same red car object  
  
        Vehicle blueCar = factory.getCar("Blue"); // Creates a new blue car object  
  
        redCar1.start();  
        redCar2.start();  
        blueCar.start();  
    }  
}
```

# Vehicle
```java
// Vehicle interface  
public interface Vehicle {  
    void start();  
    void stop();  
    String getColor();  
}
```

# VehicleFactory
```java
import java.util.HashMap;  
import java.util.Map;  
  
// VehicleFactory to create and manage vehicles  
public class VehicleFactory {  
    private Map<String, Vehicle> carsByColor = new HashMap<>();  
  
    public Vehicle getCar(String color) {  
        // Check if a car with the given color already exists  
        if (carsByColor.containsKey(color)) {  
            return carsByColor.get(color);  
        } else {  
            // If not, create a new car with the specified color and store it  
            Vehicle car = new Car(color);  
            carsByColor.put(color, car);  
            return car;  
        }  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231106203045.png)
