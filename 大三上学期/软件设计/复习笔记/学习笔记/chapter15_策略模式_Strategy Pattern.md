# Chapter15  
## PPT概述  

### Gof定义与概念   
定义一系列算法，封装每个算法，并使它们可以互换。策略让算法独立于使用它的客户而变化。    
Define a family of algorithms, encapsulate each one, and make them interchangeable.  Strategy lets the algorithm vary independently from the clients that use it.   

假设有一个应用程序，您有多种算法，并且这些算法中的每一种都可以执行特定任务。客户端可以动态地选择这些算法中的任何一种来满足其当前需求。策略模式建议您在单独的类中实现这些算法。当您将算法封装在一个单独的类中时，您将其称为策略。使用策略对象的对象通常称为上下文对象。这些“算法”在某些应用中也被称为行为。  
Suppose there is an application where you have multiple algorithms and each of these  algorithms can perform a specific task. A client can dynamically pick any of these  algorithms to serve its current need. The strategy pattern suggests that you implement these algorithms in separate  classes. When you encapsulate an algorithm in a separate class, you call it a strategy.  An object that uses the strategy object is often referred to as a context object. These  “algorithms” are also called behaviors in some applications.   

### 实例    
假设您有一个整数列表并且您想要对它们进行排序。您可以使用各种算法来做到这一点；例如，冒泡排序、归并排序、快速排序、插入排序等。因此，您可以拥有具有许多不同变体的排序算法。现在您可以在单独的类中实现这些变体（算法）中的每一个，并在客户端代码中传递这些类的对象以对整数列表进行排序    

### 类图介绍    
![image.png](https://s2.loli.net/2022/11/20/Aq8u5xQ6OyFgpnc.png)    

![image.png](https://s2.loli.net/2022/11/20/Y4wSQLTCzJZx29q.png)    

## 书籍示例和介绍   
### Java实现    
```java
//Context class
public abstract class Vehicle {
    /*A context object contains reference variable for the strategy
    object interface type.*/
    TransportMedium transportMedium;

    public Vehicle() {
    }

    public void showTransportMedium() {
        transportMedium.transport();
    }    

    public void commonJob() {
        System.out.println("We all can be used to transport");
    }

    public abstract void showMe();
    // 每个子类根据自己的情况，拥有不同的showMe的实现   
}

class Boat extends Vehicle {
    public Boat() {
        transportMedium = new WaterTransport();
    }

    @Override
    public void showMe() {
        System.out.println("I am a boat.");
    }
}

// Aeroplane.java
class Aeroplane extends Vehicle {
    public Aeroplane() {
        transportMedium = new AirTransport();
    }

    @Override
    public void showMe() {
        System.out.println("I am an aeroplane.");
    }
}

// 该接口定义了不同的情形   
interface TransportMedium {
    public void transport();
}

class WaterTransport implements TransportMedium {
    @Override
    public void transport() {
        System.out.println("I am transporting in water.");
    }
}
//AirTransport.java

//This class represents an algorithm/behavior.
class AirTransport implements TransportMedium {
    @Override
    public void transport() {
        System.out.println("I am transporting in air.");
    }
}

// StrategyPatternExample.java
//Client code
class StrategyPatternExample {
    public static void main(String[] args) {
        System.out.println("***Strategy Pattern Demo***");
        Vehicle vehicleContext = new Boat();
        vehicleContext.showMe();
        vehicleContext.showTransportMedium();
        System.out.println("________");
        vehicleContext = new Aeroplane();
        vehicleContext.showMe();
        vehicleContext.showTransportMedium();
    }
}

```

## 补充 
### 1.使用策略设计模式的主要优势是什么？    
• 这种模式使您的类独立于算法。在这里，一个类在运行时动态地将算法委托给策略对象（封装算法）。因此，您可以简单地说算法的选择在编译时不受约束。    

• This pattern makes your classes independent from algorithms. Here, a  class delegates the algorithms to the strategy object (that encapsulates  the algorithm) dynamically at runtime. So, you can simply say that the  choice of the algorithm is not bound at compile time.

• 更容易维护您的代码库。    
• Easier maintenance of your codebase.  

• 易于扩展。 
• It is easily extendable.  

### 2.与策略设计模式相关的主要挑战是什么？    
• 添加上下文类会导致我们的应用程序中出现更多对象。  
• The addition of context classes causes more objects in our  application.  

• 应用程序的用户必须了解不同的策略；否则，输出可能会让他们感到惊讶。因此，客户端代码与不同策略的实现之间存在紧密耦合。  
• Users of the application must be aware of different strategies;  otherwise, the output may surprise them. So, there exists a tight  coupling between the client code and the implementation of  different strategies. 

• 当您引入新的行为/算法时，您可能还需要更改客户端代码。 
• Users of the application must be aware of different strategies;  otherwise, the output may surprise them. So, there exists a tight  coupling between the client code and the implementation of  different strategies. 

### 菜鸟教程补充    
主要解决：在有多种算法相似的情况下，使用 if...else 所带来的复杂和难以维护。

何时使用：一个系统有许多许多类，而区分它们的只是他们直接的行为。    

优点：  
1、算法可以自由切换。   
2、避免使用多重条件判断。   
3、扩展性良好。 

缺点：  
1、策略类会增多。   
2、所有策略类都需要对外暴露。   

注意事项：如果一个系统的策略多于四个，就需要考虑使用混合模式，解决策略类膨胀的问题。    