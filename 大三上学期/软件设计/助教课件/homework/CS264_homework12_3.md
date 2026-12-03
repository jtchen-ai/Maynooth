**There are two mobile phone brands, OPPO and VIVO. Each brand has its own software, appstore and camera. Please use the bridge pattern to design a class hierarchy to describe them (note: each class should have a void run() method)**

# AppStore
```java
class AppStore implements PhoneSoftware {  
    @Override  
    public void runSoftware() {  
        System.out.println("App Store is running");  
    }  
}
```

# Camera
```java
class Camera implements PhoneSoftware {  
    @Override  
    public void runSoftware() {  
        System.out.println("Camera app is running");  
    }  
}
```

# Main
```java
public class Main {  
    public static void main(String[] args) {  
        PhoneSoftware appStore = new AppStore();  
        PhoneSoftware camera = new Camera();  
  
        PhoneBrand oppoPhone = new Oppo(appStore);  
        PhoneBrand vivoPhone = new Vivo(camera);  
  
        oppoPhone.run();  
        System.out.println();  
        vivoPhone.run();  
    }  
}
```

# Oppo
```java
class Oppo extends PhoneBrand {  
    public Oppo(PhoneSoftware software) {  
        super(software);  
    }  
  
    @Override  
    public void run() {  
        System.out.println("OPPO phone is running:");  
        software.runSoftware();  
    }  
}
```

# PhoneBrand
```java
abstract class PhoneBrand {  
    protected PhoneSoftware software;  
  
    public PhoneBrand(PhoneSoftware software) {  
        this.software = software;  
    }  
  
    public abstract void run();  
}
```

# PhoneSoftware
```java
interface PhoneSoftware {  
    void runSoftware();  
}
```

# Vivo
```java
class Vivo extends PhoneBrand {  
    public Vivo(PhoneSoftware software) {  
        super(software);  
    }  
  
    @Override  
    public void run() {  
        System.out.println("VIVO phone is running:");  
        software.runSoftware();  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231108192647.png)
