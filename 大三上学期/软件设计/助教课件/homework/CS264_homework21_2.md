**Use mediatior pattern to let two countries communicate with each other. The Mediator is UN, and the colleagues are China and USA.Write a Test class to test the Result.**

# code

## China
```java
class China extends Country {  
    public China(UnitedNations mediator) {  
        super(mediator);  
    }  
  
    @Override  
    public void sendMessage(String message) {  
        mediator.sendMessage(message, this);  
    }  
}
```

## Country
```java
abstract class Country {  
    protected UnitedNations mediator;  
  
    public Country(UnitedNations mediator) {  
        this.mediator = mediator;  
    }  
  
    public abstract void sendMessage(String message);  
}
```

## MediatorPatternTest
```java
public class MediatorPatternTest {  
    public static void main(String[] args) {  
        // Create mediator  
        UnitedNations mediator = new UnitedNationsMediator();  
  
        // Create countries with the mediator  
        Country china = new China(mediator);  
        Country usa = new USA(mediator);  
  
        // Send messages through the mediator  
        china.sendMessage("Let's discuss trade agreements.");  
        usa.sendMessage("Sure, let's find a mutually beneficial solution.");  
    }  
}
```

## UnitedNations
```java
interface UnitedNations {  
    void sendMessage(String message, Country country);  
}
```

## UnitedNationsMediator
```java
class UnitedNationsMediator implements UnitedNations {  
    @Override  
    public void sendMessage(String message, Country country) {  
        if (country instanceof China) {  
            // China received a message  
            System.out.println("Message from USA: " + message);  
        } else if (country instanceof USA) {  
            // USA received a message  
            System.out.println("Message from China: " + message);  
        }  
    }  
}
```

## USA
```java
class USA extends Country {  
    public USA(UnitedNations mediator) {  
        super(mediator);  
    }  
  
    @Override  
    public void sendMessage(String message) {  
        mediator.sendMessage(message, this);  
    }  
}
```


## result
![image.png|500](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231219203430.png)
