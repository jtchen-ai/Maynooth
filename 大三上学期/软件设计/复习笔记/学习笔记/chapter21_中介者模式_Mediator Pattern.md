# Chapter21  
## PPT概述  

### Gof定义与概念   
定义一个对象，该对象封装一组对象如何交互。调解器通过防止对象相互显式引用来促进松散耦合，它允许您独立地改变它们的交互    
Define an object that encapsulates how a set of objects interact. Mediator promotes loose coupling by keeping objects from referring to each other explicitly, and it lets you vary their interaction independently 

中介者负责控制和协调不能明确相互引用的特定对象组的交互。因此，您可以将中介者想象成这些对象通过它相互交谈的中介。这种实现有助于减少不同对象之间的互连数量。因此，您可以促进系统中的松散耦合。    
A mediator takes the responsibility of controlling and coordinating the interactions of a specific group of objects that cannot refer to each other explicitly. So, you can imagine a mediator as an intermediary through whom these objects talk to each other. This kind of implementation helps reduce the number of interconnections among different objects. As a result, you can promote loose coupling in the system.    

所以，在这个设计中，对象通信被封装在一个中介对象中，这样它们就不能直接相互通信，你可以减少它们之间的依赖关系。  
So, in this design, object communications are encapsulated with a mediator object so that they cannot communicate directly with each other and you reduce the dependencies among them.  

### 例子    
当航班需要起飞时，会进行一系列验证。这些类型的验证符合所有组件/部件（相互依赖）都处于完美状态。 
还要考虑飞行员（接近或离开航站区）何时与塔台通信。他们不会与来自不同航空公司的其他飞行员明确沟通。他们只将自己的状态发送到塔。这些塔还发送信号以确认哪架飞机可以起飞或降落。您必须注意，这些塔并不能控制整个飞行过程。他们只在终端区域实施约束。    


### 类图介绍    
中介者模式的一个通用结构（基本上采用了 GoF 的设计模式：可重用面向对象软件的元素）通常用图 21-1 中的图来描述 
![image.png](https://s2.loli.net/2022/12/11/w3nqUFiulvN4BfA.png)    

Mediator：定义接口以提供 Colleague 对象之间的通信。 
ConcreteMediator：维护 Colleague 对象的列表。它实现了 Mediator 接口并协调 Colleague 对象之间的通信。    
Colleague：定义了与其他Colleagues通信的接口。   
ConcreteColleague1 和 ConcreteColleague2：实现 Colleague 接口。这些对象通过中介相互通信。   

![image.png](https://s2.loli.net/2022/12/11/PVpIrw52AWc7nx9.png)    

![image.png](https://s2.loli.net/2022/12/11/VhyzLEIjFoxqC9B.png)    

## 书籍示例和介绍   
### 书中实现    
```java
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

// 定义接口以提供 Colleague 对象之间的通信  
public interface Mediator
{
    void register(Employee employee);
    void sendMessage(Employee employee, String msg) throws
            InterruptedException;
}
// ConcreteMediator 
// 维护同事对象的列表。它实现了 Mediator 接口并协调 Colleague 对象之间的通信。
class ConcreteMediator implements Mediator
{
    // 维护对应的Employee 的 List   
    List<Employee> participants = new ArrayList<Employee>();
    @Override
    public void register(Employee employee)
    {
        participants.add(employee);
    }
    public void displayRegisteredEmployees()
    {
        // 展示目前List中的Employee
        System.out.println("At present,registered employees are:");
        for (Employee employee: participants)
        {
            System.out.println(employee.getName());
        }
    }

    // 中介者中发送信息的功能，传入发送信息的人，已经对应的信息 
    @Override
    public void sendMessage(Employee employee, String msg) throws
            InterruptedException
    {
        // 这里还通过了Employee是否在List中而发送不同的信息 

        if (participants.contains(employee))
        {
            System.out.println(employee.getName() +" posts:"+ msg+"Last message posted at "+ LocalDateTime.now());
                    Thread.sleep(1000);
        }
        else
        {
            System.out.println("An outsider named "+ employee.getName()+" is trying to send some messages.");
        }
    }
}
// The abstract class-Employee
abstract class Employee
{
    protected Mediator mediator;
    protected String name;
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    // Constructor
    // 构造方法在每次构造员工的时候都同时指定其中介者   
    public Employee(Mediator mediator)
    {
        this.mediator = mediator;
    }

    // 发送方法，实质上都是通过调用中介者来实现的   
    public void sendMessage(String msg) throws InterruptedException
    {
        mediator.sendMessage(this, msg);
    }
    public abstract String employeeType();
}
// Junior Employee
class JuniorEmployee extends Employee
{
    public JuniorEmployee(Mediator mediator, String name)
    {
        super(mediator);
        this.name = name;
    }
    @Override
    public String employeeType()
    {
        return "JuniorEmployee";
    }
}
//Senior Employee
class SeniorEmployee extends Employee
{
    // Constructor
    public SeniorEmployee(Mediator mediator, String name)
    {
        super(mediator);
        this.name = name;
    }
    @Override
    public String employeeType()
    {
        return "SeniorEmployee";
    }
}
// Unknown participant.
class Unknown extends Employee
{
    // Constructor
    public Unknown(Mediator mediator, String name)
    {
        super(mediator);
        this.name = name;
    }
    @Override
    public String employeeType()
    {
        return "Outsider";
    }
}
class MediatorPatternExample {
    public static void main(String[] args) throws InterruptedException {
        System.out.println("***Mediator Pattern Demo***\n");
        ConcreteMediator mediator = new ConcreteMediator();
        JuniorEmployee amit = new JuniorEmployee(mediator, "Amit");
        JuniorEmployee sohel = new JuniorEmployee(mediator, "Sohel");
        SeniorEmployee raghu = new SeniorEmployee(mediator, "Raghu");
//Registering participants
        mediator.register(amit);
        mediator.register(sohel);
        mediator.register(raghu);
//Displaying the participant's list
        mediator.displayRegisteredEmployees();
        System.out.println("Communication starts among participants...");
        amit.sendMessage("Hi Sohel,can we discuss the mediator pattern?");
        sohel.sendMessage("Hi Amit,yup, we can discuss now.");
        raghu.sendMessage("Please get back to work quickly.");
//An outsider/unknown person tries to participate
        Unknown unknown = new Unknown(mediator, "Jack");
        unknown.sendMessage("Hello Guys..");
    }
}
```

### 菜鸟教程实现    
我们通过聊天室实例来演示中介者模式。实例中，多个用户可以向聊天室发送消息，聊天室向所有的用户显示消息。我们将创建两个类 ChatRoom 和 User。User 对象使用 ChatRoom 方法来分享他们的消息。

MediatorPatternDemo，我们的演示类使用 User 对象来显示他们之间的通信。

![image.png](https://s2.loli.net/2022/12/15/YqZQflKWb8Hz1ae.png)    

```java
// 首先创建ChatRoom类，本次的中介者类      
import java.util.Date;
 
public class ChatRoom {
   public static void showMessage(User user, String message){
      System.out.println(new Date().toString()
         + " [" + user.getName() +"] : " + message);
   }
}

// 定义聊天室的用户，即User类   
public class User {
   private String name;
 
   public String getName() {
      return name;
   }
 
   public void setName(String name) {
      this.name = name;
   }
 
   public User(String name){
      this.name  = name;
   }
 
   public void sendMessage(String message){
      ChatRoom.showMessage(this,message);
   }
}

// 测试 
public class MediatorPatternDemo {
   public static void main(String[] args) {
      User robert = new User("Robert");
      User john = new User("John");
 
      robert.sendMessage("Hi! John!");
      john.sendMessage("Hello! Robert!");
   }
}
```

## 补充 
### 1.使用中介者模式有什么好处？    
• 您可以降低系统中对象通信的复杂性。    
You can reduce the complexity of objects’ communication in a system.    

• 该模式促进了松耦合。  
The pattern promotes loose coupling.

• 它减少了系统中子类的数量。    
It reduces number of subclasses in the system.  

• 您可以将“多对多”关系替换为“一对多”关系，这样更容易阅读和理解。 （考虑我们在这种情况下的第一个例子）。并且作为一个明显的效果，维护变得容易。   
You can replace “many-to-many” relationship with “one-to-many” relationships, so it is much easier to read and understand.(Consider our first illustration in this context). And as an obvious effect, maintenance becomes easy.

• 您可以使用此模式通过中介提供集中控制。    
You can provide a centralized control through the mediator with this pattern.   

• 简而言之，我们的目标始终是从我们的代码中消除（对象之间的）紧密耦合，并且这种模式在这种情况下得分很高。    
In short, it is always our aim to remove tight coupling (among objects) from our code and this pattern scores high in this context. 

### 2.使用中介者模式有什么缺点？    
• 在某些情况下，实施适当的封装很棘手。  
In some cases, implementing the proper encapsulation is tricky. 

• 如果在其中放置过多逻辑，中介对象的体系结构可能会变得复杂。中介模式的不当使用可能会导致“上帝类”反模式。    
The mediator object’s architecture may become complex if you put too much logic inside it. An inappropriate use of the mediator pattern may end up with a “God Class” antipattern. 

• 有时维持中介者成为一个大问题。    
Sometimes maintaining the mediator becomes a big concern.   

### 3.我发现facade模式和mediator模式有一些相似之处。这是否正确？    
是的。在中介器中，您不是使用单个对象的接口，而是在多个对象之间创建多路复用接口以提供平滑过渡    
In mediator,instead of working with an interface of a single object, you are making a multiplexed interface among multiple objects to provide smooth transitions.

### 4.在此模式中，您正在减少各种对象之间的互连数量。由于这种减少，您获得了哪些主要好处？    
对象之间更多的互连可以形成一个整体系统，系统的行为很难改变（系统的行为分布在许多对象中）。作为副作用，您可能需要创建许多子类来将这些更改引入系统    
More interconnections among objects can make a monolithic system where the system’s behavior is difficult to change (the system’s behavior is distributed among many objects). As a side effect, you may need to create many subclasses to bring those changes in the system    

### 5.我能不能简单地说，如果一个类只是简单地调用多个对象的方法，它就是中介者？  
完全不是。调解器的关键目的是简化系统中对象之间的复杂通信。我建议你始终牢记GoF的定义和相应的概念。
Not at all. The key purpose of a mediator is to simplify the complex communications among objects in a system. I suggest that you always keep in mind the GoF definition and the corresponding concepts.    

### 菜鸟教程补充    
主要解决：对象与对象之间存在大量的关联关系，这样势必会导致系统的结构变得很复杂，同时若一个对象发生改变，我们也需要跟踪与之相关联的对象，同时做出相应的处理。    

何时使用：多个类相互耦合，形成了网状结构。  

使用场景： 1、系统中对象之间存在比较复杂的引用关系，导致它们之间的依赖关系结构混乱而且难以复用该对象。 2、想通过一个中间类来封装多个类中的行为，而又不想生成太多的子类。    

优点：  
1、降低了类的复杂度，将一对多转化成了一对一。   
2、各个类之间的解耦。   
3、符合迪米特原则。   

缺点：
中介者会庞大，变得复杂难以维护。    