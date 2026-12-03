# AppDatagram
```java
// Implementation of the App datagram  
class AppDatagram implements Datagram {  
    @Override  
    public void send() {  
        System.out.println("Send IP datagram!");  
    }  
}

```

# Datagram
```java
// Network datagram interface  
interface Datagram {  
    void send();  
}

```

# Main
```java
public class Main {  
    public static void main(String[] args) {  
        // Create an App datagram  
        Datagram appDatagram = new AppDatagram();  
  
        // Wrap the App datagram with a UDP decorator  
        Datagram udpMessage = new UDPMessage(appDatagram);  
        udpMessage.send();  
  
        System.out.println();  
  
        // Wrap the App datagram with a TCP decorator  
        Datagram tcpMessage = new TCPMessage(appDatagram);  
        tcpMessage.send();  
    }  
}

```

# TCPMessage
```java
// TCP message decorator  
class TCPMessage extends TransportLayer {  
    public TCPMessage(Datagram datagram) {  
        super(datagram);  
    }  
  
    public void addHeader() {  
        System.out.println("Add TCP header to the message.");  
    }  
  
    @Override  
    public void send() {  
        addHeader();  
        super.send();  
    }  
}

```

# TransportLayer
```java
// Abstract decorator for the transport layer  
abstract class TransportLayer implements Datagram {  
    private Datagram datagram;  
  
    public TransportLayer(Datagram datagram) {  
        this.datagram = datagram;  
    }  
  
    @Override  
    public void send() {  
        datagram.send();  
    }  
}

```

# UDPMessage
```java
// UDP message decorator  
class UDPMessage extends TransportLayer {  
    public UDPMessage(Datagram datagram) {  
        super(datagram);  
    }  
  
    public void addHeader() {  
        System.out.println("Add UDP header to the message.");  
    }  
  
    @Override  
    public void send() {  
        addHeader();  
        super.send();  
    }  
}

```


# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231103124640.png)
