
# Computer
```java
  
public class Computer {  
  
    private CPU cpu;  
    private Motherboard motherboard;  
    private GraphicsCard graphicsCard;  
    private Memory memory;  
    private HardDisk hardDisk;  
  
    public Computer(ComputerFactory factory) {  
        cpu = factory.createCPU();  
        motherboard = factory.createMotherboard();  
        graphicsCard = factory.createGraphicsCard();  
        memory = factory.createMemory();  
        hardDisk = factory.createHardDisk();  
    }  
  
    public void displayConfiguration() {  
        System.out.println("Configuration");  
        System.out.println("CPU: " + cpu.getConfiguration());  
        System.out.println("Motherboard: " + motherboard.getConfiguration());  
        System.out.println("Graphics Card: " + graphicsCard.getConfiguration());  
        System.out.println("Memory: " + memory.getConfiguration());  
        System.out.println("Hard Disk: " + hardDisk.getConfiguration());  
    }  
  
    public void calculatePrice() {  
        double total = cpu.getPrice() + motherboard.getPrice() + graphicsCard.getPrice() + memory.getPrice() + hardDisk.getPrice();  
        System.out.println("Total Price: " + total);  
    }  
  
}
```


# ComputerFactory
```java

public interface ComputerFactory {  
  
    CPU createCPU();  
  
    Motherboard createMotherboard();  
  
    GraphicsCard createGraphicsCard();  
  
    Memory createMemory();  
  
    HardDisk createHardDisk();  
  
}
```

# CPU
```java
public interface CPU {  
  
    String getConfiguration() ;  
  
    double getPrice();  
  
}

```

# GraphicsCard
```java
public interface GraphicsCard {  
  
    String getConfiguration() ;  
  
    double getPrice();  
  
}

```

# HardDisk
```java
public interface HardDisk {  
  
    String getConfiguration();  
  
    double getPrice();  
  
}

```

# Memory
```java
public interface Memory {  
  
    String getConfiguration();  
  
    double getPrice();  
  
}

```

# Motherboard
```java
public interface Motherboard {  
  
    String getConfiguration() ;  
  
    double getPrice();  
  
}

```

# ProComputerFactory
```java
public class ProComputerFactory implements ComputerFactory{  
  
    @Override  
    public CPU createCPU() {  
        return new ProCPU();  
    }  
  
    @Override  
    public Motherboard createMotherboard() {  
        return new ProMotherboard();  
    }  
  
    @Override  
    public GraphicsCard createGraphicsCard() {  
        return new ProGraphicsCard();  
    }  
  
    @Override  
    public Memory createMemory() {  
        return new ProMemory();  
    }  
  
    @Override  
    public HardDisk createHardDisk() {  
        return new ProHardDisk();  
    }  
  
}

```

# ProCPU
```java
public class ProCPU implements CPU {  
  
    @Override  
    public String getConfiguration() {  
        return "Pro CPU";  
    }  
  
    @Override  
    public double getPrice() {  
        return 200;  
    }  
}

```

# ProGraphicsCard
```java
public class ProGraphicsCard implements GraphicsCard{  
  
    @Override  
    public String getConfiguration() {  
        return "Pro Graphics Card";  
    }  
  
    @Override  
    public double getPrice() {  
        return 200;  
    }  
}

```

# ProHardDisk
```java
public class ProHardDisk implements HardDisk{  
  
    @Override  
    public String getConfiguration() {  
        return "Pro Hard Disk";  
    }  
  
    @Override  
    public double getPrice() {  
        return 200;  
    }  
  
}

```

# ProMemory
```java
public class ProMemory implements Memory{  
  
    @Override  
    public String getConfiguration() {  
        return "Pro Memory";  
    }  
  
    @Override  
    public double getPrice() {  
        return 200;  
    }  
  
}

```

# ProMotherboard
```java
public class ProMotherboard implements Motherboard{  
  
    @Override  
    public String getConfiguration() {  
        return "Pro Motherboard";  
    }  
  
    @Override  
    public double getPrice() {  
        return 200;  
    }  
  
}

```

# StandardComputerFactory
```java
public class StandardComputerFactory implements ComputerFactory{  
  
    @Override  
    public CPU createCPU() {  
        return new StandardCPU();  
    }  
  
    @Override  
    public Motherboard createMotherboard() {  
        return new StandardMotherboard();  
    }  
  
    @Override  
    public GraphicsCard createGraphicsCard() {  
        return new StandardGraphicsCard();  
    }  
  
    @Override  
    public Memory createMemory() {  
        return new StandardMemory();  
    }  
  
    @Override  
    public HardDisk createHardDisk() {  
        return new StandardHardDisk();  
    }  
  
}

```

# StandardCPU
```java
public class StandardCPU implements CPU {  
  
    @Override  
    public String getConfiguration() {  
        return "Standard CPU";  
    }  
  
    @Override  
    public double getPrice() {  
        return 100;  
    }  
  
}

```

# StandardGraphicsCard
```java
public class StandardGraphicsCard implements GraphicsCard{  
  
    @Override  
    public String getConfiguration() {  
        return "Standard Graphics Card";  
    }  
  
    @Override  
    public double getPrice() {  
        return 100;  
    }  
}

```

# StandardHardDisk
```java
public class StandardHardDisk implements HardDisk{  
  
    @Override  
    public String getConfiguration() {  
        return "Standard Hard Disk";  
    }  
  
    @Override  
    public double getPrice() {  
        return 100;  
    }  
}

```

# StandardMemory
```java
public class StandardMemory implements Memory{  
  
    @Override  
    public String getConfiguration() {  
        return "Standard Memory";  
    }  
  
    @Override  
    public double getPrice() {  
        return 100;  
    }  
  
}

```

# StandardMotherboard
```java
public class StandardMotherboard implements Motherboard{  
  
    @Override  
    public String getConfiguration() {  
        return "Standard Motherboard";  
    }  
  
    @Override  
    public double getPrice() {  
        return 100;  
    }  
  
}

```

# Test
```java
public class  Test {  
  
    public static void main(String[] args) {  
        System.out.println("Option 1");  
        Computer standard = new Computer(new StandardComputerFactory());  
        standard.displayConfiguration();  
        standard.calculatePrice();  
  
        System.out.println("\nOption 2");  
        Computer pro = new Computer(new ProComputerFactory());  
        pro.displayConfiguration();  
        pro.calculatePrice();  
    }  
  
}

```


# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021232807.png)
