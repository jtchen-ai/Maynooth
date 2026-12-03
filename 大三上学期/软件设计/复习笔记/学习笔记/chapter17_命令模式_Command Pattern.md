# Chapter17  
## PPT概述  

### Gof定义与概念   
将一个请求封装为一个对象，从而让你用不同的请求、队列或日志请求来参数化客户端，并支持可撤销的操作。  
Encapsulate a request as an object, thereby letting you parameterize clients with different requests, queues, or log requests, and supports undoable operations.    

这里封装了一个方法调用过程。通常，有四个相关术语：调用者、客户、命令和接收者。命令对象可以以特定于接收者类的方式调用接收者的方法。然后接收器开始处理作业。命令对象单独传递给调用程序对象以调用命令。客户对象持有调用者对象和命令对象。客户端只做出决定——执行哪些命令——然后它将命令传递给调用者对象（用于执行）  
Here you encapsulate a method invocation process. In general, four terms are associated: invoker, client, command, and receiver. A command object can invoke a method of the receiver in a way that is specific to that receiver’s class. The receiver then starts processing the job. A command object is separately passed to the invoker object to invoke the command. The client object holds the invoker object and the command objects. The client only makes the decision—which commands to execute—and then it passes the command to the invoker object (for that execution)    

### 例子    
当你用铅笔画东西时，你可能需要撤销（擦掉并重画）一些部分，以使它变得更好。  


### 类图介绍    
![image.png](https://s2.loli.net/2022/11/28/XE4pgNQuLKRAHnY.png)    

![image.png](https://s2.loli.net/2022/11/28/fIpMqihBP649rZk.png)    


## 书籍示例和介绍   
### 书本实现    
```java
interface Command
{
    //Typically this method does not take any argument.
    //Some of the reasons are:
    //1.We supply all the information when it is created.
    //2.Invoker may reside in different address space.etc.
    void executeCommand();
    // 命令都有"执行"的方法 
}
// Command接口，定义了相关的命令    

// MyUndoCommand定义了执行撤回的命令    
class MyUndoCommand implements Command
{
    // 实现了Command 接口的类都需要维护一个Receiver
    // 具体负责执行各个命令的就是Receiver    
    private Receiver receiver;
    public MyUndoCommand(Receiver receiver)
    {
        this.receiver=receiver;
    }
    @Override
    public void executeCommand()
    {
        //Perform any optional task prior to UnDo
        receiver.doOptionalTaskPriorToUndo();
        //Call UnDo in receiver now
        receiver.performUndo();
    }
}

// 同理的Redo命令   
class MyRedoCommand implements Command
{
    private Receiver receiver;
    public MyRedoCommand(Receiver receiver) {
        this.receiver = receiver;
    }

    @Override
    public void executeCommand()
    {
        //Perform any optional task prior to ReDo
        receiver.doOptionalTaskPriorToRedo();
        //Call ReDo in receiver now
        receiver.performRedo();
    }
}

// Reciver类，真正执行操作的地方    
//Receiver Class
class Receiver
{
    public void performUndo()
    {
        System.out.println("Performing an undo command in Receiver.");
    }
    public void performRedo()
    {
        System.out.println("Performing an redo command in Receiver.");
    }
    /*Optional method-If you want to perform
    any prior tasks before undo operations.*/
    public void doOptionalTaskPriorToUndo()
    {
        System.out.println("Executing -Optional Task/s prior to execute undo command.");
    }
    /*Optional method-If you want to perform
    any prior tasks before redo operations*/
    public void doOptionalTaskPriorToRedo()
    {
        System.out.println("Executing -Optional Task/s prior to execute redo command.");
    }
}

// 负责进行命令的调用的类Invoker    
//Invoker class
class Invoker
{
    Command commandToBePerformed;
    //Alternative approach:
    //You can also initialize the invoker with a command object
 /*public Invoker(Command command)
 {
 this.commandToBePerformed = command;
 }*/

    // 而设置操作的Command
    //Set the command
    public void setCommand(Command command)
    {
        this.commandToBePerformed = command;
    }
    
    // 使用Command  
    //Invoke the command
    public void invokeCommand()
    {
        commandToBePerformed.executeCommand();
    }
}

// 逻辑:Client 使用Invoker,Invoker有对应的设置Command的方式 
// 对应的Command实际上操控着Receiver的各个方法  
// Invoker通过设置并使用不同的Command类，来达到相应的目的   
//Client
class CommandPatternExample {
    public static void main(String[] args) {
        System.out.println("***Command Pattern Demo***\n");
        /*Client holds both the Invoker and Command Objects*/
        Receiver intendedReceiver = new Receiver();
        MyUndoCommand undoCmd = new MyUndoCommand(intendedReceiver);
        //If you use parameterized constructor of Invoker
        //use the following line of code.
        //Invoker invoker = new Invoker(undoCmd);
        Invoker invoker = new Invoker();
        invoker.setCommand(undoCmd);
        invoker.invokeCommand();
        MyRedoCommand redoCmd = new MyRedoCommand(intendedReceiver);
        invoker.setCommand(redoCmd);
        invoker.invokeCommand();
    }
}
```

## 补充 
### 1.为什么需要调用者(Invoker)？   
大多数时候，程序员试图在面向对象编程中封装数据和相应的方法。但是如果你仔细看，你会发现在这个模式中，你试图封装命令对象。换句话说，你是从不同的角度来实现封装    

### 2.与命令模式相关的主要优势是什么？      
• 创建请求和最终执行是分离的。客户可能不知道调用者是如何执行操作的。    
• Requests for creation and the ultimate execution are decoupled.Clients may not know how an invoker is performing the operations.

• 您可以创建宏（命令序列）。   
• You can create macros (sequence of commands).     

• 可以在不影响现有系统的情况下添加新命令。      
• New commands can be added without affecting the existing system. 

• 最重要的是，您可以支持撤消/重做操作。 
• Most importantly, you can support the undo/redo operations.   

### 3.与命令模式相关的挑战/缺陷是什么？     
• 要支持更多的命令，您需要创建更多的类。因此，随着时间的推移，维护可能会很困难。    
• To support more commands, you need to create more classes. So, maintenance can be difficult as time goes on.  

• 当发生错误情况时如何处理错误或决定如何处理返回值变得棘手。客户可能想了解这些。但是这里你解耦了命令和客户端代码，所以这些情况很难处理。在调用程序也在不同线程中运行的多线程环境中，挑战变得非常重要。  

• How to handle errors or make a decision about what to do with return values when an erroneous situation occurs becomes tricky. A client may want to know about those. But here you decouple the command with client codes, so these situations are difficult to handle. The challenge becomes significant in a multithreaded environment where the invoker is also running in a different thread. 

### 菜鸟教程补充    
优点： 1、降低了系统耦合度。 2、新的命令可以很容易添加到系统中去。

1.降低系统的耦合度。发起命令的对象和具体的实现完全解耦。(将请求调用者与请求接收者进行解耦) 
2.创建请求和最终执行是分离的。客户可能不知道调用者是如何执行操作的。    
3.可以比较容易地设计一个命令队列和宏命令（组合命令） 
4.可以在不影响现有系统的情况下添加新命令。增加和删除命令都比较方便。
5.有比较好的扩展性。如果要扩展新命令 , 直接定义新的命令对象即可 ; 如果要执行一组命令 , 发送一组命令给接收者即可。
6.可以支持撤消/重做操作。 


缺点：使用命令模式可能会导致某些系统有过多的具体命令类。

使用场景：认为是命令的地方都可以使用命令模式，比如： 1、GUI 中每一个按钮都是一条命令。 2、模拟 CMD。

注意事项：系统需要支持命令的撤销(Undo)操作和恢复(Redo)操作，也可以考虑使用命令模式，见命令模式的扩展。