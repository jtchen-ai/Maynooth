# Describe
We can use Bridge Pattern in this problem

# code
## AbstractMessage
```java
public abstract class AbstractMessage {  
    protected MessageImplementor impl;  
  
    public AbstractMessage(MessageImplementor impl) {  
        this.impl = impl;  
    }  
  
    public void sendMessage(String message, String toUser) {  
        impl.send(message, toUser);  
    }  
}
```

## CommonMessage
```java
public class CommonMessage extends AbstractMessage {  
    public CommonMessage(MessageImplementor impl) {  
        super(impl);  
    }  
  
    @Override  
    public void sendMessage(String message, String toUser) {  
        impl.send(message, toUser);  
    }  
}
```

## MessageEmail
```java
public class MessageEmail implements MessageImplementor {  
    @Override  
    public void send(String message, String toUser) {  
        System.out.println("use Email, send " + message + " to " + toUser);  
    }  
}
```

## MessageImplementor
```java
public interface MessageImplementor {  
    void send(String message, String toUser);  
}
```

## MessageSMS
```java
public class MessageSMS implements MessageImplementor {  
    @Override  
    public void send(String message, String toUser) {  
        System.out.println("use SMS, send " + message + " to " + toUser);  
    }  
}
```

## SpecialUrgencyMessage
```java
public class SpecialUrgencyMessage extends AbstractMessage {  
    public SpecialUrgencyMessage(MessageImplementor impl) {  
        super(impl);  
    }  
  
    @Override  
    public void sendMessage(String message, String toUser) {  
        message += " specially urgent";  
        super.sendMessage(message,toUser);  
    }  
}
```

## Test
```java
public class Test {  
    public static void main(String[] args) {  
        MessageImplementor impl=new MessageSMS();  
        AbstractMessage m = new CommonMessage(impl);  
        m.sendMessage("drink coffee", "A");  
        m = new UrgentMessage(impl);  
        m.sendMessage("drink coffee", "A");  
        m = new SpecialUrgencyMessage(impl);  
        m.sendMessage("drink coffee", "A");  
  
        impl  = new MessageEmail();  
        m = new CommonMessage(impl);  
        m.sendMessage("drink tea", "B");  
        m = new UrgentMessage(impl);  
        m.sendMessage("drink tea", "B");  
        m = new SpecialUrgencyMessage(impl);  
        m.sendMessage("drink tea", "B");  
    }  
}
```

## UrgentMessage
```java
public class UrgentMessage extends AbstractMessage {  
    public UrgentMessage(MessageImplementor impl) {  
        super(impl);  
    }  
  
    @Override  
    public void sendMessage(String message, String toUser) {  
        message += " urgent";  
        super.sendMessage(message,toUser);  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231215132418.png)
