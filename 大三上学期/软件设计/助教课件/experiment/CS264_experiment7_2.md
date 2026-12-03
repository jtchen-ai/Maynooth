# BareComputer
```java
// Bare metal class  
class BareComputer implements Machine {  
    @Override  
    public void run() {  
        System.out.println("Bare metal machine is running.");  
    }  
}
```

# Decorator
```java
// Abstract decorator class  
abstract class Decorator implements Machine {  
    protected Machine machine;  
  
    public Decorator(Machine machine) {  
        this.machine = machine;  
    }  
  
    @Override  
    public void run() {  
        machine.run();  
    }  
}
```

# EclipseDecorator
```java
// Concrete decorator class - Eclipse software decorator  
class EclipseDecorator extends Decorator {  
    public EclipseDecorator(Machine machine) {  
        super(machine);  
    }  
  
    public void setEclipse() {  
        System.out.println("Eclipse software is installed.");  
    }  
  
    @Override  
    public void run() {  
        setEclipse();  
        super.run();  
    }  
}
```

# LinuxDecorator
```java
// Concrete decorator class - Linux configuration decorator  
class LinuxDecorator extends Decorator {  
    public LinuxDecorator(Machine machine) {  
        super(machine);  
    }  
  
    public void setLinux() {  
        System.out.println("Linux operating system is configured.");  
    }  
  
    @Override  
    public void run() {  
        setLinux();  
        super.run();  
    }  
}
```

# Machine
```java
// Abstract machine interface  
interface Machine {  
    void run();  
}
```

# Main
```java
public class Main {  
    public static void main(String[] args) {  
        // Create a bare metal machine  
        Machine bareComputer = new BareComputer();  
  
        // Configure a Linux system  
        Machine linuxMachine = new LinuxDecorator(bareComputer);  
  
        // Configure a Windows system  
        Machine windowsMachine = new WindowsDecorator(bareComputer);  
  
        // Install Eclipse software  
        Machine eclipseMachine = new EclipseDecorator(bareComputer);  
  
        // Run different configurations  
        System.out.println("Configuring and running Linux machine:");  
        linuxMachine.run();  
  
        System.out.println("\nConfiguring and running Windows machine:");  
        windowsMachine.run();  
  
        System.out.println("\nConfiguring and running machine with Eclipse installed:");  
        eclipseMachine.run();  
    }  
}
```

# WindowsDecorator
```java
// Concrete decorator class - Windows configuration decorator  
class WindowsDecorator extends Decorator {  
    public WindowsDecorator(Machine machine) {  
        super(machine);  
    }  
  
    public void setWindows() {  
        System.out.println("Windows operating system is configured.");  
    }  
  
    @Override  
    public void run() {  
        setWindows();  
        super.run();  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231103124815.png)
