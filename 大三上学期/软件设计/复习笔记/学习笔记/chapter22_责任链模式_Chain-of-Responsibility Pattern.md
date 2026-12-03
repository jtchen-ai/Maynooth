# Chapter22  
## PPT概述  

### Gof定义与概念   
通过为多个对象提供处理请求的机会，避免将请求的发送者与其接收者耦合。链接接收对象并沿着链传递请求，直到一个对象处理它。  

Avoid coupling the sender of a request to its receiver by giving more than one object a chance to handle the request. Chain the receiving objects and pass the request along the chain until an object handles it.  

在这种模式中，您形成了一个对象链，链中的每个对象都处理一种特定类型的请求。如果一个对象不能完全处理请求，它会将请求传递给链中的下一个对象。可以遵循相同的过程，直到到达链的末尾。这种请求处理机制使您可以灵活地在链的末端添加新的处理对象（处理程序）。图 22-1 描述了这样一个具有 N 个处理程序的链。

In this pattern, you form a chain of objects where each object in the chain handles a particular kind of request. If an object cannot handle the request fully, it passes the request to the next object in the chain. The same process may follow until the end of a chain is reached. This kind of request handling mechanism gives you the flexibility to add a new processing object (handler) at the end of the chain. Figure 22-1 depicts such a chain with N number of handlers. Figure 22-1. The concept of a chain-of-responsibility pattern   

![image.png](https://s2.loli.net/2022/12/11/R4VMJaPzXxQyNci.png)        

### 实例    
每个组织都雇用客户服务主管，他们直接从客户那里接收反馈或投诉。如果员工无法正确回答客户的问题，他们会将这些问题/升级报告转发给组织中的相应部门。这些部门不会试图同时解决一个问题。在调查的第一阶段，似乎负责的部门会分析案件，如果他们认为应该将问题转交给另一个部门，他们就会这样做。

当病人去医院时，也会发生类似的情况。一个科室的医生可以将病人转诊到另一个科室做进一步诊断    

### 类图介绍    
让我们考虑在计算机世界示例中讨论的场景。让我们进一步假设在以下示例中，您可以处理可能来自电子邮件或传真支柱的正常和高优先级问题。    
![image.png](https://s2.loli.net/2022/12/11/6ypujM74nrkwTVB.png)

![image.png](https://s2.loli.net/2022/12/11/YXGMigAZcRdL92x.png)    

## 书籍示例和介绍   
### 书本Java实现    
```java
// 设定两种仓库类型 
enum MessagePriority {
    NORMAL,
    HIGH
}

// 定义Message，主要包括携带的text和优先级
class Message {
    public String text;
    public MessagePriority priority;

    public Message(String msg, MessagePriority p) {
        text = msg;
        this.priority = p;
    }
}

// 定义接收者的接口
// 一个方法进行判断，另一个方法进行传递（将Message给下一个Receiver）
interface Receiver {
    boolean handleMessage(Message message);

    void nextErrorHandler(Receiver nextReceiver);
}

// 管理Receiver的类（设置了第一个Receiver和得到的Message）
class IssueRaiser {
    public Receiver setFirstReceiver;

    public void setFirstErrorHandler(Receiver firstErrorHandler) {
        this.setFirstReceiver = firstErrorHandler;
    }

    public void raiseMessage(Message message) {
        if (setFirstReceiver != null)
            setFirstReceiver.handleMessage(message);
    }
}

// 相关的Receiver实现类，主要对于“handleMessage”给出不同判断==============
// FaxErrorHandler class
class FaxErrorHandler implements Receiver {
    private Receiver nextReceiver;

    @Override
    public void nextErrorHandler(Receiver nextReceiver) {
        this.nextReceiver = nextReceiver;
    }

    @Override
    public boolean handleMessage(Message message) {
        if (message.text.contains("Fax")) {
            System.out.println(" FaxErrorHandler processed " + message.
                    priority + " priority issue :" + message.text);
            return true;
        } else {
            if (nextReceiver != null)
                nextReceiver.handleMessage(message);
        }
        return false;
    }
}

// EmailErrorHandler class
class EmailErrorHandler implements Receiver {
    private Receiver nextReceiver;

    @Override
    public void nextErrorHandler(Receiver nextReceiver) {
        this.nextReceiver = nextReceiver;
    }

    @Override
    public boolean handleMessage(Message message) {
        if (message.text.contains("Email")) {
            System.out.println(" EmailErrorHandler processed " + message.
                    priority + " priority issue: " + message.text);
            return true;
        } else {
            if (nextReceiver != null)
                nextReceiver.handleMessage(message);
        }
        return false;
    }
}

// 相关的Receiver实现类，主要对于“handleMessage”给出不同判断==============

//Client code
class ChainofResponsibilityPattern {
    public static void main(String[] args) {
        System.out.println("\n ***Chain of Responsibility Pattern Demo***\n");
/* Forming the chain as IssueRaiser->FaxErrorhandler->
EmailErrorHandler*/
        Receiver faxHandler, emailHandler;
//Objects of the chains
        IssueRaiser issueRaiser = new IssueRaiser();
        faxHandler = new FaxErrorHandler();
        emailHandler = new EmailErrorHandler();
//Making the chain
//Starting point:IssueRaiser will raise issues and set the first
//handler
        issueRaiser.setFirstErrorHandler(faxHandler);
//FaxErrorHandler will pass the error to EmailHandler if needed.
        faxHandler.nextErrorHandler(emailHandler);
//EmailErrorHandler will be placed at the last position in the chain
        emailHandler.nextErrorHandler(null);
        Message m1 = new Message("Fax is going slow.",
                MessagePriority.NORMAL);
        Message m2 = new Message("Emails are not reaching.",
                MessagePriority.HIGH);
        Message m3 = new Message("In Email, CC field is disabled always.",
                MessagePriority.NORMAL);
        Message m4 = new Message("Fax is not reaching destinations.",
                MessagePriority.HIGH);
        issueRaiser.raiseMessage(m1);
        issueRaiser.raiseMessage(m2);
        issueRaiser.raiseMessage(m3);
        issueRaiser.raiseMessage(m4);
    }
}
```

### 菜鸟教程实现    
我们创建抽象类 AbstractLogger，带有详细的日志记录级别。然后我们创建三种类型的记录器，都扩展了 AbstractLogger。每个记录器消息的级别**是否属于自己的级别，如果是则相应地打印出来，否则将不打印并把消息传给下一个记录器**  
![image.png](https://s2.loli.net/2022/12/17/5sWbmTSJLYR7rn3.png)
```java
// 创建抽象的记录器类   
public abstract class AbstractLogger{
    public static int INFO = 1; 
    public static int DEBUG = 2;    
    public static int ERROR = 3;    

    // 责任链当中的下一元素   
    protected AbstractLogger nextLogger ; 

    // 写日志，如果等级低，则写下（属于自己的级别）
    public void logMessage(int level, String message){
        if(this.level <= level){
            write(message);
        }
        
        // 如然后如果有下一元素，进行责任链的传送   
        if(nextLogger !=null){
            nextLogger.logMessage(level, message);
        }
    }

    // 不同类自己的write方法    
    abstract protected void write(String message);  

}

class ConsoleLogger extends AbstractLogger {
 
   public ConsoleLogger(int level){
      this.level = level;
   }
 
   @Override
   protected void write(String message) {    
      System.out.println("Standard Console::Logger: " + message);
}

    //创建扩展了该记录器类的实体类。
class ErrorLogger extends AbstractLogger {
 
   public ErrorLogger(int level){
      this.level = level;
   }
 
   @Override
   protected void write(String message) {    
      System.out.println("Error Console::Logger: " + message);
   }
}

class FileLogger extends AbstractLogger {
 
   public FileLogger(int level){
      this.level = level;
   }
 
   @Override
   protected void write(String message) {    
      System.out.println("File::Logger: " + message);
   }
}

// 创建并测试   
// 创建不同类型的记录器。赋予它们不同的错误级别，并在每个记录器中设置下一个记录器。每个记录器中的下一个记录器代表的是链的一部分 

class ChainPatternDemo {
   
   private static AbstractLogger getChainOfLoggers(){

    // 设置对应的Logger以及其级别   
      AbstractLogger errorLogger = new ErrorLogger(AbstractLogger.ERROR);
      AbstractLogger fileLogger = new FileLogger(AbstractLogger.DEBUG);
      AbstractLogger consoleLogger = new ConsoleLogger(AbstractLogger.INFO);
 
    // 设定每个logger对应的下一个logger
      errorLogger.setNextLogger(fileLogger);
      fileLogger.setNextLogger(consoleLogger);
 
      return errorLogger;  
   }
 
   public static void main(String[] args) {
      AbstractLogger loggerChain = getChainOfLoggers();
 
      loggerChain.logMessage(AbstractLogger.INFO, "This is an information.");
 
      loggerChain.logMessage(AbstractLogger.DEBUG, 
         "This is a debug level information.");
 
      loggerChain.logMessage(AbstractLogger.ERROR, 
         "This is an error information.");
   }
}

```

## 补充 
### 1.使用责任链设计模式有哪些优势？    
• 您可以有多个对象来处理一个请求。 （请注意，如果处理程序无法处理整个请求，它可能会将责任转发给链中的下一个处理程序）。     
You can have more than one object to handle a request. (Notice that if a handler cannot handle the whole request, it may forward the responsibility to the next handler in the chain).

• 链的节点可以动态添加或删除。另外，您可以打乱顺序。例如，如果您注意到大部分问题都与电子邮件处理有关，那么您可以将 EmailErrorHandler 作为链中的第一个处理程序来节省应用程序的平均处理时间。         
The nodes of the chain can be added or removed dynamically.Also, you can shuffle the order. For example, if you notice that the majority of issues are with email processing, then you may place EmailErrorHandler as the first handler in the chain to save the average processing time of the application.

• 处理程序不需要知道链中的下一个处理程序将如何处理请求。它只关注自己的处理机制。    
A handler does not need to know how the next handler in the chain will handle the request. It focuses only on its own handling mechanism.

• 在此模式中，您正在促进松散耦合，因为它将（请求的）发送者与接收者分离。    
In this pattern, you are promoting loose coupling because it decouples the senders (of requests) from the receivers.    

### 2.与使用责任链设计模式相关的挑战是什么  
• 不能保证请求将被处理（全部或部分），因为您可能到达链的末端；但是您可能没有找到任何明确的接收者来处理请求。
There is no guarantee that the request will be handled (fully or partially) because you may reach the end of the chain; but it is possible that you have not found any explicit receiver to handle the request. 

• 这种设计的调试可能会变得棘手。    
Debugging may become tricky with this kind of design.   

### 3.您如何处理已到达链末端但根本未处理请求的情况  
一种简单的解决方案是使用 try/catch（或 try/finally 或 try/catch/finally）块。您可以将处理程序放在这些结构中。您可能会注意到，一个 try 块也可以与多个 catch 块相关联。最后，如果没有人可以处理该请求，您可以使用适当的消息引发异常并在预期的 catch 块中捕获异常以引起您的注意（或以某种不同的方式处理它）。 GoF 在类似的上下文中谈到了 Smalltalk 的自动转发机制 doesNotUnderstand。如果一条消息找不到合适的处理程序，它会在 doesNotUnderstand 实现中被捕获，可以覆盖这些实现以在对象的后继者中转发消息，将其记录在文件中，并将其存储在队列中以供以后处理，或者您可以简单地执行任何操作其他预期的操作。但是您必须注意，默认情况下，此方法会引发异常，需要以适当的方式进行处理。   

### 4.简而言之，如果处理程序无法完全处理请求，它将把它传递给下一个处理程序。这个对吗？  
Yes

### 5.观察者模式和责任链模式的相似之处。    
在观察者模式中，所有注册用户并行获得通知；但是在责任链模式中，链中的对象以顺序的方式一个接一个地被通知。这个过程一直持续到一个对象完全处理通知（或者你到达链的末端）    

### 菜鸟教程补充    
主要解决：职责链上的处理者负责处理请求，客户只需要将请求发送到职责链上即可，无须关心请求的处理细节和请求的传递，所以职责链将请求的发送者和请求的处理者解耦了。

何时使用：在处理消息的时候以过滤很多道。

如何解决：拦截的类都实现统一接口。

使用场景： 1、有多个对象可以处理同一个请求，具体哪个对象处理该请求由运行时刻自动确定。 2、在不明确指定接收者的情况下，向多个对象中的一个提交一个请求。 3、可动态指定一组对象处理请求

优点： 
1、降低耦合度。它将请求的发送者和接收者解耦。   
2、简化了对象。使得对象不需要知道链的结构。     
3、增强给对象指派职责的灵活性。通过改变链内的成员或者调动它们的次序，允许动态地新增或者删除责任。   
4、增加新的请求处理类很方便。   


缺点： 
1、不能保证请求一定被接收。     
2、系统性能将受到一定影响，而且在进行代码调试时不太方便，可能会造成循环调用。   
3、可能不容易观察运行时的特征，有碍于除错。 