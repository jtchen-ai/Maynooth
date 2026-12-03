**Can you elaborate how state pattern is useful with a door opening and closing scenario?**

# solution
In the scenario of a door opening and closing, we implemented the State pattern through the following steps:
1. **Define State Interface:** Create the `DoorState` interface, which includes `open` and `close` methods.
2. **Implement Concrete State Classes:** Create `OpenState` and `CloseState` classes, both implementing the `DoorState` interface. Each class defines behavior in a specific state and allows switching to another state when necessary.
3. **Create Context Class:** Design the `Door` class as the context, containing a reference to the current state. Provide a `setState` method to allow changing the door's state at runtime.
4. **Client Code:** In the client code, create a `Door` instance and simulate door behavior by calling the `open` and `close` methods. The State pattern enables the object's behavior to change with its state, maintaining system flexibility and scalability.

# code
## CloseState
```java
public class CloseState implements DoorState {  
    @Override  
    public void open(Door door) {  
        System.out.println("Opening the door.");  
        door.setState(new OpenState());  
    }  
  
    @Override  
    public void close(Door door) {  
        System.out.println("The door is already closed.");  
    }  
}
```

## Door
```java
public class Door {  
    private DoorState currentState;  
  
    public Door() {  
        this.currentState = new CloseState();  
    }  
  
    public void setState(DoorState state) {  
        this.currentState = state;  
    }  
  
    public void open() {  
        currentState.open(this);  
    }  
  
    public void close() {  
        currentState.close(this);  
    }  
}
```

## DoorClient
```java
public class DoorClient {  
    public static void main(String[] args) {  
        Door door = new Door();  
        door.close(); // The door is already closed.  
        door.open();  // Opening the door.  
        door.close(); // Closing the door.  
        door.open();  // Opening the door.  
        door.open();  // The door is already open.  
    }  
}
```

## DoorState
```java
public interface DoorState {  
    void open(Door door);  
    void close(Door door);  
}
```

## OpenState
```java
public class OpenState implements DoorState {  
    @Override  
    public void open(Door door) {  
        System.out.println("The door is already open.");  
    }  
  
    @Override  
    public void close(Door door) {  
        System.out.println("Closing the door.");  
        door.setState(new CloseState());  
    }  
}
```

## result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231213104708.png)

