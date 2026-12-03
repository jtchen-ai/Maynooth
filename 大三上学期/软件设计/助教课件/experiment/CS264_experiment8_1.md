# ChargeAdapter
```java
// Adapter class to adapt the three-hole plug to a two-hole socket  
class ChargeAdapter implements TwoHoleIf {  
    private ThreeHoleIf laptop;  
  
    public ChargeAdapter(ThreeHoleIf laptop) {  
        this.laptop = laptop;  
    }  
  
    @Override  
    public void chargeWithTwoHoles() {  
        System.out.println("Using an adapter to charge the laptop.");  
        laptop.chargeWithThreeHoles();  
    }  
}
```

# Laptop
```java
// Laptop class implementing the ThreeHoleIf interface  
class Laptop implements ThreeHoleIf {  
    @Override  
    public void chargeWithThreeHoles() {  
        System.out.println("Charging with a three-hole plug.");  
    }  
}
```

# PowerSocket
```java
// PowerSocket class implementing the TwoHoleIf interface  
class PowerSocket implements TwoHoleIf {  
    @Override  
    public void chargeWithTwoHoles() {  
        System.out.println("Charging with a two-hole socket.");  
    }  
}
```

# Test
```java
public class Test {  
    public static void main(String[] args) {  
        // Create a laptop and a two-hole socket  
        ThreeHoleIf laptop = new Laptop();  
        TwoHoleIf powerSocket = new PowerSocket();  
  
        // Use an adapter to connect the laptop to the two-hole socket  
        TwoHoleIf adapter = new ChargeAdapter(laptop);  
        adapter.chargeWithTwoHoles();  
    }  
}
```

# ThreeHoleIf
```java
// Three-hole plug interface  
interface ThreeHoleIf {  
    void chargeWithThreeHoles();  
}
```

# TwoHoleIf
```java
// Two-hole socket interface  
interface TwoHoleIf {  
    void chargeWithTwoHoles();  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231103125110.png)
