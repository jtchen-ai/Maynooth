# BinaryObserver
```java
package CS370.experiment13_16_2;  
  
public class BinaryObserver implements Observer {  
    private IntegerSubject subject;  
  
    public BinaryObserver(IntegerSubject subject) {  
        this.subject = subject;  
        this.subject.attach(this);  
    }  
  
    @Override  
    public void update() {  
        System.out.println("Binary String: " + Integer.toBinaryString(subject.getNum()));  
    }  
}
```

# HexaObserver
```java
package CS370.experiment13_16_2;  
  
public class  HexaObserver implements Observer {  
    private IntegerSubject subject;  
  
    public HexaObserver(IntegerSubject subject) {  
        this.subject = subject;  
        this.subject.attach(this);  
    }  
  
    @Override  
    public void update() {  
        System.out.println("Hexadecimal String: " + Integer.toHexString(subject.getNum()).toUpperCase());  
    }  
}
```

# IntegerSubject
```java
package CS370.experiment13_16_2;  
  
import java.util.ArrayList;  
import java.util.List;  
  
public class IntegerSubject implements Subject {  
    private List<Observer> observers = new ArrayList<>();  
    private int num;  
  
    public int getNum() {  
        return num;  
    }  
  
    public void setNum(int num) {  
        this.num = num;  
        notifyObservers();  
    }  
  
    @Override  
    public void attach(Observer o) {  
        observers.add(o);  
    }  
  
    @Override  
    public void detach(Observer o) {  
        observers.remove(o);  
    }  
  
    @Override  
    public void notifyObservers() {  
        for (Observer observer : observers) {  
            observer.update();  
        }  
    }  
}
```

# Observer
```java
package CS370.experiment13_16_2;  
  
public interface Observer {  
    void update();  
}
```

# Subject
```java
package CS370.experiment13_16_2;  
  
public interface Subject {  
    void attach(Observer o);  
    void detach(Observer o);  
    void notifyObservers();  
}
```

# Test
```java
package CS370.experiment13_16_2;  
  
public class Test {  
    public static void main(String[] args) {  
        IntegerSubject subject = new IntegerSubject();  
        new BinaryObserver(subject);  
        new HexaObserver(subject);  
  
        System.out.println("Original Integer: 15");  
        subject.setNum(15);  
  
        System.out.println();  
  
        System.out.println("Original Integer: 10");  
        subject.setNum(10);  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231228060126.png)
