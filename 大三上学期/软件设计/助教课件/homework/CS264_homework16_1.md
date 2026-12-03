# GlassHouse
```java
// GlassHouse.java  
public class GlassHouse extends HouseTemplate {  
    @Override  
    public void buildWalls() {  
        System.out.println("Building Glass Walls");  
    }  
}
```

# HouseTemplate
```java
// HouseTemplate.java  
public abstract class HouseTemplate {  
    // Template method, final so subclasses can't override  
    public final void buildHouse() {  
        buildFoundation();  
        buildWalls();  
        buildWindows();  
        System.out.println("House is built.");  
    }  
  
    // Default implementation  
    private void buildWindows() {  
        System.out.println("Building Glass Windows");  
    }  
  
    // Methods to be implemented by subclasses  
    public abstract void buildWalls();  
  
    private void buildFoundation() {  
        System.out.println("Building foundation with cement, iron rods, and sand");  
    }  
}
```

# HousingClient
```java
// HousingClient.java  
public class HousingClient {  
    public static void main(String[] args) {  
        System.out.println("Wooden House:");  
        HouseTemplate woodenHouse = new WoodenHouse();  
        woodenHouse.buildHouse();  
        System.out.println("************");  
  
        System.out.println("Glass House:");  
        HouseTemplate glassHouse = new GlassHouse();  
        glassHouse.buildHouse();  
    }  
}
```

# a
```java
// WoodenHouse.java  
public class WoodenHouse extends HouseTemplate {  
    @Override  
    public void buildWalls() {  
        System.out.println("Building Wooden Walls");  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231122194921.png)
