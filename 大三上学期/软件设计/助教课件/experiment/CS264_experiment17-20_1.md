# Command
```java
package CS370.Experiment17;  
  
public interface Command {  
   void executeCommand();  
}
```

# DehydrateCommand
```java
package CS370.Experiment17;  
  
public class DehydrateCommand implements Command{  
   public Receiver receiver;  
   public DehydrateCommand(Receiver receiver) {  
      this.receiver = receiver;  
   }  
   public void executeCommand() {  
      receiver.performDehydrate();  
   }  
  
}
```

# Invoker
```java
package CS370.Experiment17;  
  
public class Invoker {  
  
   Command commandToBePerformed;  
   public void setCommand(Command command) {  
      this.commandToBePerformed = command;  
   }  
     
   public void invokeCommand() {  
      commandToBePerformed.executeCommand();  
   }  
}
```

# Receiver
```java
package CS370.Experiment17;  
  
public class Receiver {  
  
   public void performWash() {  
      // TODO Auto-generated method stub  
      System.out.println("Performing a washing operation");  
   }  
     
   public void performDehydrate() {  
      // TODO Auto-generated method stub  
      System.out.println("Performing a dehydrating operation");  
  
   }  
}
```

# Test
```java
package CS370.Experiment17;  
  
public class Test {  
  
   public static void main(String[] args) {  
      // TODO Auto-generated method stub  
      System.out.println("***Command Pattern Demo***\n");  
      /*Client holds both the Invoker and Command Objects*/  
      Receiver intendedReceiver = new Receiver();  
      DehydrateCommand dehydrate = new DehydrateCommand(intendedReceiver);  
      Invoker invoker = new Invoker();  
      invoker.setCommand(dehydrate);  
      invoker.invokeCommand();  
      WashingCommand wash = new WashingCommand(intendedReceiver);  
   // Invoker invoker = new Invoker();  
      invoker.setCommand(wash);  
      invoker.invokeCommand();  
   }  
  
}
```

# WashingCommand
```java
package CS370.Experiment17;  
  
public class WashingCommand implements Command{  
   public Receiver receiver;  
   public WashingCommand(Receiver receiver) {  
      this.receiver = receiver;  
   }  
   public void executeCommand() {  
      receiver.performWash();  
   }  
  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231228061448.png)
