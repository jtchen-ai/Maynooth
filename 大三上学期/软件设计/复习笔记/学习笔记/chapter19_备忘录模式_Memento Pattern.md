# Chapter19   
## PPT概述  

### Gof定义与概念   
在不违反封装的情况下，捕获并外部化对象的内部状态，以便以后可以将对象恢复到该状态。  
Without violating encapsulation, capture and externalize an object’s internal state so that the object can be restored to this state later. 

在您的应用程序中，您可能需要支持“撤消”操作。为此，您需要记录对象的内部状态。因此，您必须将此状态信息保存在可以再次引用的位置，以恢复对象的旧状态。但一般来说，对象封装了它们的状态，而这些状态是外部世界无法访问的。所以，如果你公开了状态信息，那么你就违反了封装。     

memento 的字典意思是提醒（过去的事件）。所以，您可以猜想，使用这种模式，您可以将对象恢复到它以前的状态，但它确保您在不违反封装的情况下实现您的目标。

In your application, you may need to support “undo” operations. To achieve this, you need to record the internal state of an object. So, you must save this state information in a place that can be referred again to revert back the old state of the object. But in general, objects encapsulate their states, and those states are inaccessible to the outer world. So, if you expose the state information, then you violate encapsulation. 

The dictionary meaning of memento is reminder (of past events). So, you can guess that using this pattern, you can restore an object to its previous state, but it ensures that you achieve your goal without violating the encapsulation.

### 简介    
浏览代码并按照注释进行操作以供参考。在此示例中，涉及三个对象：纪念品Memento、发起人Originator和看管人caretaker。 （这些名称很常见，所以我在我们的实现中保留了相同的命名约定。）   

发起者对象具有内部状态。客户端可以在其中设置状态。纪念品对象可以根据发起者的判断存储尽可能多或尽可能少的发起者状态。当看守者想要记录发起者的状态时，它会向发起者请求当前状态。因此，它首先向发起者询问纪念品对象。  

### 类图介绍    
![image.png](https://s2.loli.net/2022/12/06/xTDMPJ6iu3tbhG1.png)    

![image.png](https://s2.loli.net/2022/12/06/esB24WaUnoq3ZDp.png)    

## 书籍示例和介绍   
有Java实现版本和菜鸟教程实现版本    
### Java实现    
```java
class Memento {
    // Memento 通过来定义相关的存储内容（存档本体）
    private int stateId;

    public Memento(int stateId) {
        this.stateId = stateId;
    }

    public int getStateId() {
        return stateId;
    }
    /*This class does not have the
    setter method.We need to use this class
    to get the state of the object only.*/
    /*public void setState(String state) {
    this.state = state;
    }*/
}

/*
The 'Originator' class
WikiPedia notes( for your reference):
Make an object (originator) itself responsible for:
1.Saving its internal state to a(memento) object and
2.Restoring to a previous state from a(memento) object.
3.Only the originator that created a memento is allowed to access it.
让对象（发起者）本身负责：
1.将其内部状态保存到（纪念品）对象和 【保存】
2.从（纪念品）对象恢复到以前的状态。 【恢复】
3.只有创建纪念品的始作俑者可以访问它。

简单来说，Originator就是那个进行存储的存读挡系统    
*/
class Originator {
    private int stateId;

    public Originator() {
        this.stateId = 0;
        System.out.println(" Originator is created with state id : " + stateId);
    }

    public int getStateId() {
        return stateId;
    }

    public void setStateId(int stateId) {
        System.out.println(" Setting the state id of the originator to : " + stateId);
        this.stateId = stateId;
    }

    //Saving its internal state to a(memento) object
    public Memento saveMemento(int stateId) {
        System.out.println(" Saving originator's current state id. ");
        //Create memento with the current state and return it.
        return new Memento(stateId);
    }

    //Restoring to a previous state from a(memento) object.
    public void revertMemento(Memento previousMemento) {
        System.out.println(" Restoring to state id..." + previousMemento.
                getStateId());
        this.stateId = previousMemento.getStateId();
        System.out.println(" Current state id of originator : " + stateId);
    }
}

/*
The 'Caretaker' class.
WikiPedia notes( for your reference):
1.A client (caretaker) can request a memento from the originator to save
the internal state of the originator and
2.Pass a memento back to the originator (to restore to a previous state)
This enables to save and restore the internal state of an originator
without violating its encapsulation.

1.客户端（看守者）可以向发起者请求备忘录以保存发起者的内部状态，并且
2.将纪念品传回发起者（恢复到以前的状态）这使得能够在不违反其封装的情况下保存和恢复发起者的内部状态。    
*/
class MementoPatternExample {
    public static void main(String[] args) {
        System.out.println("***Memento Pattern Demo***\n");
        //Originator is initialized with a state
        Originator originatorObject = new Originator();
        Memento mementoObject;
        originatorObject.setStateId(1);  //originator将此状态设置为1    
        // A client (caretaker) can request a memento from the originator
        //to save the internal state of the originator

        mementoObject = originatorObject.saveMemento(originatorObject. getStateId());   
        // mementoObject（存档）得到了对应的state(由originatorObject提供)并且进行存取  


        System.out.println(" Snapshot #1: Originator's current state id is saved in caretaker.");
        //A client (or caretaker) cannot set/modify the memento's state
        //mementoObject.setState("arbitratyState");//error
        //Changing the state id of Originator


        originatorObject.setStateId(2);
        mementoObject = originatorObject.saveMemento(originatorObject.getStateId());
        System.out.println(" Snapshot #2: Originator's current state id is saved in caretaker.");
        // 同理进行第二个存档的存取 

        //Changing the state id of Originator again.
        originatorObject.setStateId(3);
        // 推进到第三个状态 

        //Reverting back to previous state id.
        originatorObject.revertMemento(mementoObject);
        // 回退到某个mementoObject存取的状态，这里输入的就是2#状态 
    }
}
```

### 菜鸟教程补充    
备忘录模式使用三个类 Memento、Originator 和 CareTaker。Memento 包含了要被恢复的对象的状态。 

Originator 创建并在 Memento 对象中存储状态。        
Caretaker 对象负责从 Memento 中恢复对象的状态。 

MementoPatternDemo，我们的演示类使用 CareTaker 和 Originator 对象来显示对象的状态恢复。
```java
// 1.创建 Memento类,用于存储状态    
public class Memento{
    private String state ; 

    public Memento(String state){
        this.state = state ; 
    }

    public String getState(){
        return states ; 
    }
}

// Originator类 -> 用于创建存档 
public class Originator{
    private String state ; 

    public void setState(String state){
        this.state = state ; 
    }

    public String getState(){
        return state ; 
    }

    public Memento saveStateToMemento(){
        return new Memento(state) ; 
    }

    public void getStateFromMemento(Memento Memento){
        state = Memento.getState();
    }
}

// Caretaker -> 负责恢复的部分  
public class CareTaker {
    private List<Memento> mementoList = new ArrayList<Memento>() ; 
    // 保存memeto的List 

    public void add(Memento state){
        mementoList.add(state);
    }

    public void Memento get(int index){
        return mementoList.get(index);
    }
}

public class MementoPatternDemo {
   public static void main(String[] args) {
        Originator originator = new Originator();
        CareTaker careTaker = new CareTaker();
        originator.setState("State #1");
        originator.setState("State #2");
        careTaker.add(originator.saveStateToMemento());
        originator.setState("State #3");
        careTaker.add(originator.saveStateToMemento());
        originator.setState("State #4");

        System.out.println("Current State: " + originator.getState());    
        originator.getStateFromMemento(careTaker.get(0));
        System.out.println("First saved State: " + originator.getState());
        originator.getStateFromMemento(careTaker.get(1));
        System.out.println("Second saved State: " + originator.getState());
   }
}

```

## 补充 
### 1.我可以恢复以前的快照/恢复点。但在现实生活中，我可能有多个还原点。您如何使用这种设计模式来实现它？ 
在这种情况下，您可以使用 ArrayList。    

### 2.使用纪念品设计模式的主要优点是什么？  
• 最大的优势是您始终可以丢弃不需要的更改并将其恢复到预期或稳定状态。    
• The biggest advantage is that you can always discard the unwanted changes and restore it to an intended or stable state.  

• 您不会破坏与参与此模型的关键对象关联的封装。  
• You do not compromise the encapsulation associated with the key objects that are participating in this model.

• 保持高凝聚力。    
• Maintains high cohesion.  

• 提供简单的恢复技术。  
• Provides an easy recovery technique.  

### 3.与纪念品设计模式相关的主要挑战是什么  
• 大量纪念品需要更多存储空间。同时，他们给看守者增加了额外的负担。  
• A high number of mementos require more storage. At the same time, they put additional burdens on a caretaker. 

• 前一点同时增加了维护成本。    
• The preceding point increases maintenance costs in parallel.  

• 您不能忽略保存这些状态的时间。保存状态的额外时间会降低系统的整体性能。    
• You cannot ignore the time to save these states. The additional time to save the states decreases the overall performance of the system.  

> 在 C# 或 Java 等语言中，开发人员可能更喜欢序列化/反序列化技术，而不是直接实现纪念品设计模式。这两种技术都有自己的优点/缺点。但您也可以在您的应用程序中结合这两种技术  

### 4.要支持撤消操作，我应该更喜欢哪种模式——备忘录或命令    
GoF 告诉我们这些是相关的模式。这主要取决于您想如何处理这种情况。例如，假设您要将一个整数加 10。加完之后，你想通过反向操作来撤销操作（即 50 + 10 = 60，所以要返回，你需要执行 60 –10 = 50）。在这种类型的操作中，我们不需要存储以前的状态。  

但是请考虑一种情况，您需要在操作之前存储对象的状态。在这种情况下，纪念品/备忘录就是你的救星。因此，在绘制应用程序中，您可以避免撤消绘制操作的成本。您可以在执行命令之前存储对象列表。在这种情况下，可以将此存储列表视为纪念品。您可以将此列表与关联的命令一起保存。 

因此，应用程序可以使用这两种模式来支持撤消操作。    

最后，你必须记住，在备忘录模式中存储一个备忘录对象是强制性的，这样你就可以回滚到以前的状态；但在命令模式中，没有必要存储命令。一旦你执行了一个命令，它的工作就完成了。如果您不支持“撤消”操作，您可能根本没有兴趣存储这些命令。  

### 5.Java 中的浅拷贝与深拷贝   
你用Java中的clone()方法克隆，但同时你需要实现Cloneable接口（这是一个标记接口），因为只有实现了这个Cloneable接口的Java对象才有资格进行克隆。 clone() 的默认版本创建一个浅拷贝。要创建深拷贝，您需要覆盖 clone() 方法。   

**浅拷贝与深拷贝的篇幅过长且可以独立成一个部分，这里不再赘述。需要的话再查材料**    

### 菜鸟教程补充    
意图：在不破坏封装性的前提下，捕获一个对象的内部状态，并在该对象之外保存这个状态。

主要解决：所谓备忘录模式就是在不破坏封装的前提下，捕获一个对象的内部状态，并在该对象之外保存这个状态，这样可以在以后将对象恢复到原先保存的状态。

优点： 
1、给用户提供了一种可以恢复状态的机制，可以使用户能够比较方便地回到某个历史的状态。 
2、实现了信息的封装，使得用户不需要关心状态的保存细节。 

缺点：消耗资源。如果类的成员变量过多，势必会占用比较大的资源，而且每一次保存都会消耗一定的内存。    