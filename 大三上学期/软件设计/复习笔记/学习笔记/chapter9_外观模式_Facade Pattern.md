# Chapter9  
## PPT概述  

### Gof定义与概念   
为子系统中的一组接口提供统一的接口。 Facade 定义了一个更高级别的接口，使子系统更易于使用    
Provide a unified interface to a set of interfaces in a subsystem. Facade defines a higher level interface that makes the subsystem easier to use   

Facades使客户的生活更容易。假设有一个复杂的系统，多个对象需要执行一系列的任务，而你需要与该系统进行交互。在这样的情况下，facade可以为你提供一个简化的接口，照顾到一切（创建这些对象，提供正确的任务序列等）。因此，你不必以复杂的方式与多个对象进行交互，而只需与一个对象进行交互即可   

它是那些支持松散耦合的模式之一。在这里，你强调抽象，通过暴露一个简单的接口来隐藏复杂的细节。因此，代码变得更清晰，更有吸引力。  

### 例子    
考虑使用库中的方法（在编程语言的上下文中）的情况。您不关心该方法是如何在库中实现的。您只需调用该方法来试验它的简单用法  

### 类图介绍    
在以下实现中，您创建一些机器人，然后销毁这些对象。 （这个例子中的垃圾回收上下文中没有使用“destroy”这个词）。在这里，您可以通过调用RobotFacade 类的constructMilanoRobot() 和destroyMilanoRobot() 等简单方法来构造或销毁特定类型的机器人    

从客户的角度来看，他/她只需要与facade互动（见FacadePatternExample.java）。RobotFacade在创建或摧毁一个特定种类的机器人时承担全部责任。这个门面与每个子系统（RobotHands、RobotBody、RobotColor）对话，以满足客户的要求。RobotBody类包括两个简单的静态方法，在创建或销毁机器人之前提供指令 

因此，在这个实现中，客户不需要担心独立类的创建和方法的调用顺序。    

![image.png](https://s2.loli.net/2022/10/29/SiMLgCOQTm7teGp.png)    

![image.png](https://s2.loli.net/2022/10/29/7QeCxs9HK5YqItl.png)    

## 书籍示例和介绍   

### 代码实现    
```java
package jdp2e.facade.demo;
public class RobotBody
{    
    //Instruction manual -how to create a robot    
    public static void createRobot()    
    {         
        System.out.println(" Refer the manual before creation of a robot.");    
    }    
    
    //Method to create hands of a robot    
    public void createHands()    {        
        System.out.println(" Hands manufactured.");    
    }    
    
    //Method to create remaining parts (other than hands) of a robot    
    public void createRemainingParts()    {
        System.out.println(" Remaining parts (other than hands) are created.");    
    }    
    
    //Instruction manual -how to destroy a robot    
    public static void destroyRobot()    {
        System.out.println(" Refer the manual before destroying of a robot.");
    }    
    
    //Method to destroy hands of a robot    
    public void destroyHands()    {
        System.out.println(" The robot's hands are destroyed.");
    }
    //Method to destroy remaining parts (other than hands) of a robot    
    
    public void destroyRemainingParts()    {  
        System.out.println(" The robot's remaining parts are destroyed.");   
    }
}

//RobotColor.java
package jdp2e.facade.demo;
public class RobotColor
{    
    public void setDefaultColor()    {        
        System.out.println(" This is steel color robot.");    
    }    
        
    public void setGreenColor()    {        
        System.out.println(" This is a green color robot.");    
    }
}

// RobotHands.java
package jdp2e.facade.demo;
public class RobotHands
{    
    public void setMilanoHands()    {        
        System.out.println(" The robot will have EH1 Milano hands.");    
    }  

    public void setRobonautHands()    {        
        System.out.println(" The robot will have Robonaut hands.");    
    }

    public void resetMilanoHands()    {        
        System.out.println(" EH1 Milano hands are about to be destroyed.");    
    }    
    
    public void resetRobonautHands()    {        
        System.out.println(" Robonaut hands are about to be destroyed.");    
    }
}

// RobotFacade.java
package jdp2e.facade.demo;
public class RobotFacade
{    
    // 对应的实现外观模式的类   

    // 先得到对应部分的类   
    RobotColor rColor;    
    RobotHands rHands ;    
    RobotBody rBody;    
    
    public RobotFacade()    {        
        rColor = new RobotColor();        
        rHands = new RobotHands();        
        rBody = new RobotBody();    
    }    
    
    //Constructing a Milano Robot    

    // 用户只要和外观类互动，即可创建Milano机器人，无需关心具体实现 
    public void constructMilanoRobot()    {        
        RobotBody.createRobot();        
        System.out.println("Creation of a Milano Robot Start.");        
        rColor.setDefaultColor();        
        rHands.setMilanoHands();        
        rBody.createHands();        
        rBody.createRemainingParts();        
        System.out.println(" Milano Robot Creation End.");
        System.out.println();    
    }

    //Constructing a Robonaut Robot    
    // 同理，调用对应的内容生产Robonaut机器人   
    public void constructRobonautRobot()    {       
    RobotBody.createRobot();         
    System.out.println("Initiating the creational process of a Robonaut Robot.");        
    rColor.setGreenColor();        
    rHands.setRobonautHands();        
    rBody.createHands();       
    rBody.createRemainingParts();        
    System.out.println("A Robonaut Robot is created.");        
    System.out.println();    
    }    


    //==============
    // 摧毁同理，不赘述 
    //==============
    
    //Destroying a Milano Robot    
    public void destroyMilanoRobot()    {        
        RobotBody.destroyRobot();         
        System.out.println(" Milano Robot's destruction process is started.");        
        rHands.resetMilanoHands();        
        rBody.destroyHands();        
        rBody.destroyRemainingParts();        
        System.out.println(" Milano Robot's destruction process is over.");        System.out.println();    
        }    
        
    //Destroying a Robonaut Robot    
    public void destroyRobonautRobot()    {        
        RobotBody.destroyRobot();         
        System.out.println(" Initiating a Robonaut Robot's destruction process.");        
        rHands.resetRobonautHands();        
        rBody.destroyHands();        
        rBody.destroyRemainingParts();      
        System.out.println(" A Robonaut Robot is destroyed.");
        System.out.println();
    }
}

//Client code
//FacadePatternExample.java
package jdp2e.facade.demo;
public class FacadePatternExample {    
    public static void main(String[] args) {        
        System.out.println("***Facade Pattern Demo***\n");        
        
        //Creating Robots        
        RobotFacade milanoRobotFacade = new RobotFacade();        
        milanoRobotFacade.constructMilanoRobot();        
        RobotFacade robonautRobotFacade = new RobotFacade();        
        robonautRobotFacade.constructRobonautRobot();        
        
        //Destroying robots 
        milanoRobotFacade.destroyMilanoRobot();        
        robonautRobotFacade.destroyRobonautRobot()  
    }
}

```

## 补充 
### 1.使用外观模式的主要优势是什么？    
1.如果一个系统由许多子系统组成，管理所有这些子系统将变得非常困难，并且客户可能会发现很难与这些子系统中的每一个单独通信。在这种情况下，外观模式非常方便。它为客户提供了一个简单的界面。简而言之，您不是呈现复杂的子系统，而是向客户端呈现一个简化的界面。这种方法还通过将客户端与子系统分离来促进弱耦合。    
If a system consists of many subsystems, managing all those 
subsystems becomes very tough and clients may find their 
life difficult to communicate separately with each of these 
subsystems. In this scenario, facade patterns are very much 
handy. It provides a simple interface to clients. In simple words, 
instead of presenting complex subsystems, you present one 
simplified interface to clients. This approach also promotes weak 
coupling by separating a client from the subsystems 

2.它还可以帮助您减少客户端需要处理的对象数量。  
It can also help you to reduce the number of objects that a client 
needs to deal with. 

### 2.它与适配器设计模式有何不同？  
在适配器模式中，您尝试更改接口，以便客户端不会感觉到接口之间的差异。外观模式简化了界面。它们为客户端提供了一个简单的交互界面（而不是复杂的子系统）。    

### 3.与外观模式相关的挑战是什么？  
1.子系统与门面层相连。因此，你需要照顾一个额外的编码层（也就是说，你的代码库增加）。    
Subsystems are connected with the facade layer. So, you need  to take care of an additional layer of coding (i.e., your codebase  increases).   

2.当子系统的内部结构发生变化时，您也需要将变化合并到外观层中。  
When the internal structure of a subsystem changes, you need to  incorporate the changes in the facade layer also.  

3.开发人员需要了解这个新层，而他们中的一些人可能已经知道如何有效地使用子系统/API    
Developers need to learn about this new layer, whereas some of  them may already be aware of how to use the subsystems/APIs  efficiently    

### 菜鸟教程补充    
优点： 1、减少系统相互依赖。 2、提高灵活性。 3、提高了安全性    
缺点：不符合开闭原则，如果要改东西很麻烦，继承重写都不合适  

使用场景： 
1、为复杂的模块或子系统提供外界访问的模块。     
2、子系统相对独立。     
3、预防低水平人员带来的风险。   