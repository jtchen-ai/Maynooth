# Chapter14  
## PPT概述  

### Gof定义与概念   
定义对象之间的一对多依赖关系，以便当一个对象更改状态时，它的所有依赖项都会收到通知并自动更新。  
Define a one-to-many dependency between objects so that when one object changes state, all its dependents are notified and updated automatically.   

在这种模式中，有许多观察者（对象）正在观察一个特定的主题（也是一个对象）。观察者将自己注册到一个主题，以便在该主题内部发生更改时收到通知。当他们对主题失去兴趣时，他们会简单地注销该主题。它也称为发布-订阅模式。整个思路可以概括如下：使用这种模式，一个对象（主体）可以同时向多个观察者（一组对象）发送通知。     
In this pattern, there are many observers (objects) that are observing a particular subject (also an object). Observers register themselves to a subject to get a notification when there is a change made inside that subject. When they lose interest of the subject, they simply unregister from the subject. It is also referred to as the publish-subscribe pattern. The whole idea can be summarized as follows: Using this pattern, an object (subject) can send notifications to multiple observers (a set of objects) at the same time.    

### 实例    
想一想在社交媒体上拥有众多粉丝的名人。这些追随者中的每一个都想要他们最喜欢的名人的所有最新更新。因此，他们会追随名人，直到他们的兴趣减弱。当他们失去兴趣时，他们就不再关注那个名人了。您可以将这些粉丝或关注者中的每一个视为观察者，将名人视为主题  

### 类图介绍    
![image.png](https://s2.loli.net/2022/11/20/X342xQDrTF6JhHU.png)    

![image.png](https://s2.loli.net/2022/11/20/kF7PiDcbed9SqIZ.png)

## 书籍示例和介绍   
### Java实现    
```java
import java.util.*;

interface Observer {
    // 观察者具有一个更新信息的方法 
    void update(int updatedValue);
}

class ObserverType1 implements Observer {
    String nameOfObserver;

    public ObserverType1(String name) {
        this.nameOfObserver = name;
    }

    @Override
    public void update(int updatedValue) {
        System.out.println(nameOfObserver + " has received an alert: Updated myValue in Subject is: "
                + updatedValue);
    }
}

class ObserverType2 implements Observer {
    String nameOfObserver;

    public ObserverType2(String name) {
        this.nameOfObserver = name;
    }

    @Override
    public void update(int updatedValue) {
        System.out.println(nameOfObserver + " has received an alert: The current value of myValue in Subject is: "
                + updatedValue);
    }
}

interface SubjectInterface {
    // 管理订阅的接口，包括注册和取消的方法。以及通知的方法   

    void register(Observer anObserver);

    void unregister(Observer anObserver);

    void notifyRegisteredUsers(int notifiedValue);
}

class Subject implements SubjectInterface {
    private int flag;

    public int getFlag() {
        return flag;
    }

    public void setFlag(int flag) {
        this.flag = flag;
        //Flag value changed. So notify registered users/observers.
        notifyRegisteredUsers(flag);
    }

    // 管理者需要维护一个保护它的观察者的列表
    List<Observer> observerList = new ArrayList<Observer>();

    @Override
    public void register(Observer anObserver) {
        observerList.add(anObserver);
    }

    @Override
    public void unregister(Observer anObserver) {
        observerList.remove(anObserver);
    }

    // 通知参数相关 
    @Override
    public void notifyRegisteredUsers(int updatedValue) {
        for (Observer observer : observerList)
            observer.update(updatedValue);
    }
}

class ObserverPatternExample {
    public static void main(String[] args) {
        System.out.println(" ***Observer Pattern Demo***\n");
        //We have 3 observers- 2 of them are ObserverType1, 1 of them is of
//ObserverType2
        Observer myObserver1 = new ObserverType1("Roy");
        Observer myObserver2 = new ObserverType1("Kevin");
        Observer myObserver3 = new ObserverType2("Bose");
        Subject subject = new Subject();
        //Registering the observers-Roy,Kevin,Bose
        subject.register(myObserver1);
        subject.register(myObserver2);
        subject.register(myObserver3);
        System.out.println(" Setting Flag = 5 ");
        subject.setFlag(5);
        //Unregistering an observer(Roy))
        subject.unregister(myObserver1);
        //No notification this time Roy. Since it is unregistered.
        System.out.println("\n Setting Flag = 50 ");
        subject.setFlag(50);
        //Roy is registering himself again
        subject.register(myObserver1);
        System.out.println("\n Setting Flag = 100 ");
        subject.setFlag(100);
    }
}
```

## 补充 
### 1.观察者模式和责任链模式chain of responsibility pattern之间似乎有相似之处。这个对吗？   
> 责任链模式还没学，这里先记录一下  

在观察者模式中，所有注册的用户同时得到通知，而在责任链模式中，链中的对象一个一个被通知，这个过程一直持续到对象完全处理通知。

### 2.该模型支持一对多关系。这个对吗    
是的。由于一个主题可以向多个观察者发送通知，因此这种依赖关系显然描述了一对多关系    

### 3.观察者模式的主要好处是什么？  
• 主题及其注册用户（观察者）正在构建一个松散耦合的系统。他们不需要明确地了解对方。  
The subject and its registered users(observers) are making a loosely coupled system. They do not need to know each other explicitly  

• 当您从观察者的通知列表中添加或删除观察者时，无需修改主题。    
No modification is required in subjects when you add or remove 
an observer from its notification lists 

• 此外，您可以随时独立添加或删除观察者。
you can independently add or remove observers at any time.

### 4.与观察者模式相关的主要挑战是什么？    
• 毫无疑问，内存泄漏是处理任何基于事件的机制时最关心的问题。在这种情况下，自动垃圾收集器可能并不总能帮助您。您可以考虑这样一种情况，即未正确执行注销/注销操作。   
Undoubtedly, memory leak is the greatest concern when you deal with any event-based mechanism. An automatic garbage collector may not always help you in this context. You can consider such a case where the deregister/unregister operations 
are not performed properly  


• 通知的顺序不可靠。    
The order of notification is not dependable.    


• Java 对观察者模式的内置支持有一些关键限制。其中之一迫使您更喜欢继承而不是组合，因此它显然违反了倾向于相反的关键设计原则之一。     

Java’s built-in support for the observer pattern has some key restrictions, One of them forces you to prefer inheritance over composition, so it clearly violates one of the key design principles that prefers the opposite.

### 菜鸟教程补充    
主要解决：一个对象状态改变给其他对象通知的问题，而且要考虑到易用和低耦合，保证高度的协作。

何时使用：一个对象（目标对象）的状态发生改变，所有的依赖对象（观察者对象）都将得到通知，进行广播通知。

优点：  
1、观察者和被观察者是抽象耦合的。   
2、建立一套触发机制。   

缺点：  
1、如果一个被观察者对象有很多的直接和间接的观察者的话，将所有的观察者都通知到会花费很多时间。   
2、如果在观察者和观察目标之间有循环依赖的话，观察目标会触发它们之间进行循环调用，可能导致系统崩溃。     
3、观察者模式没有相应的机制让观察者知道所观察的目标对象是怎么发生变化的，而仅仅只是知道观察目标发生了变化。 

