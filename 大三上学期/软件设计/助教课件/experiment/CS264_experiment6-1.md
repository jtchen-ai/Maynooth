
# Image
```java
public interface Image {  
  
    void display();  
  
}
```

# ProxyImage
```java
public class ProxyImage implements Image {  
  
    private RealImage realImage;  
    private String fileName;  
  
    public ProxyImage(String fileName) {  
        this.fileName = fileName;  
    }  
  
    @Override  
    public void display() {  
        if (realImage == null) {  
            realImage = new RealImage(fileName);  
        }else{  
            System.out.println("Loading image from cache");  
        }  
        realImage.display();  
    }  
  
}
```

# ProxyPatternDemo
```java
public class ProxyPatternDemo {  
  
    public static void main(String[] args) {  
  
        ProxyImage proxyImage = new ProxyImage("hello.png");  
  
        // first load test  
        proxyImage.display();  
  
        System.out.println("----------");  
  
        // second load test  
        proxyImage.display();  
  
    }  
}
```

# RealImage
```java
public class RealImage implements Image {  
  
    private String fileName;  
  
    public RealImage(String fileName) {  
        this.fileName = fileName;  
        loadFromDisk();  
    }  
  
    public void loadFromDisk() {  
        System.out.println("Loading image " + fileName +" from disk");  
    }  
  
    @Override  
    public void display() {  
        System.out.println("Displaying image: " + fileName);  
    }  
  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021233344.png)
