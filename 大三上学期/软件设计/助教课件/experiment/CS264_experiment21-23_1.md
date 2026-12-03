# Colleague
```java
public abstract class Colleague {  
    protected Mediator mediator;  
  
    public Colleague(Mediator m) {  
        mediator = m;  
    }  
  
    public abstract void send(String message);  
  
    public abstract void receive(String message);  
}
```

# Colleague_I
```java
public class Colleague_I extends Colleague {  
    public Colleague_I(Mediator m) {  
        super(m);  
    }  
  
    @Override  
    public void send(String message) {  
        System.out.println("Colleague_I sends message: " + message);  
        mediator.sendMessage(message, this);  
    }  
  
    @Override  
    public void receive(String message) {  
        System.out.println("Colleague_I received message: " + message);  
    }  
}
```

# Colleague_II
```java
public class Colleague_II extends Colleague {  
    public Colleague_II(Mediator m) {  
        super(m);  
    }  
  
    @Override  
    public void send(String message) {  
        System.out.println("Colleague_II sends message: " + message);  
        mediator.sendMessage(message, this);  
    }  
  
    @Override  
    public void receive(String message) {  
        System.out.println("Colleague_II received message: " + message);  
    }  
}
```

# ConcreteMediator
```java
public class ConcreteMediator implements Mediator {  
    private Colleague_I colleagueI;  
    private Colleague_II colleagueII;  
  
    public void setColleagueI(Colleague_I colleague) {  
        colleagueI = colleague;  
    }  
  
    public void setColleagueII(Colleague_II colleague) {  
        colleagueII = colleague;  
    }  
  
    @Override  
    public void sendMessage(String msg, Colleague colleague) {  
        if (colleague == colleagueI) {  
            colleagueII.receive(msg);  
        } else {  
            colleagueI.receive(msg);  
        }  
    }  
}
```

# Mediator
```java
public interface Mediator {  
    void sendMessage(String msg, Colleague colleague);  
}
```

# Test
```java
public class Test {  
    public static void main(String[] args) {  
        ConcreteMediator mediator = new ConcreteMediator();  
  
        Colleague_I colleagueI = new Colleague_I(mediator);  
        Colleague_II colleagueII = new Colleague_II(mediator);  
  
        mediator.setColleagueI(colleagueI);  
        mediator.setColleagueII(colleagueII);  
  
        colleagueI.send("Hello");  
        colleagueII.send("Hi there!");  
    }  
}
```


# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240109205857.png)
