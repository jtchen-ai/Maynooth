# Chapter10  
## PPT概述  

### Gof定义与概念   
使用共享来有效地支持大量细粒度的对象。  
Use sharing to support large numbers of fine-grained objects efficiently.   

### 定义
享元是可以同时在多个上下文中使用的共享对象  
享元在每个上下文中充当独立对象——它与未共享的对象实例无法区分        
享元不能对它们运行的​​环境做出假设  

### 例子    
假设你有笔。您可以更换不同的笔芯以使用不同的颜色书写。因此，没有笔芯的笔被认为是具有内在数据的享元，而带有笔芯的笔被认为是外在数据  

### 类图介绍    
在以下示例中，我使用了三种不同类型的对象：小型机器人、大型机器人和固定尺寸机器人。这些机器人有两种状态：“robotTypeCreated”和“color”。第一个可以在“相似”对象之间共享，因此它是一种内在状态。第二个（颜色）由客户提供，它随上下文而变化。所以，在这个例子中它是一个外部状态。 

对于固定尺寸的机器人，客户提供哪种颜色并不重要。对于这些机器人，我忽略了外部状态，因此您可以得出结论，这些固定大小的机器人代表了非共享的享元。  

在此实现中，robotFactory 类缓存这些享元并提供获取它们的方法。

最后，这些对象是相似的。因此，一旦创建了特定的机器人，您就不想从头开始重复该过程。相反，下一次以后，您将尝试使用这些享元来满足您的需求。现在浏览带有注释的代码，以供您随时参考。

![image.png](https://s2.loli.net/2022/10/29/u9Zd42A5nN8oR7g.png)    

![image.png](https://s2.loli.net/2022/10/29/peCnAiwfmEV1XlD.png)    

## 书籍示例和介绍   
### 代码示例    
```java
package jdp2e.flyweight.demo;

import java.util.Map;
import java.util.HashMap;
import java.util.Random;

interface Robot
{    //Color comes from client.It is extrinsic.    
    // 定义了生产的机器人应该有什么功能 
    void showMe(String color);
}

//A shared flyweight implementation
class SmallRobot implements Robot
{    
    /*     
    * Intrinsic state.     
    * It is not supplied by client.     
    * So, it is independent of the flyweight’s context.    
    * This can be shared across.     
    *These data are often immutable.     
    */    
    
    private final String robotTypeCreated;    
    
    public SmallRobot()    {           
        robotTypeCreated="A small robot created";           
        System.out.print(robotTypeCreated);    
    }    


    // 暴露出对应的想要调用的功能供之后调用 
    @Override    
    public void showMe(String color)    {        
        System.out.print(" with " +color + " color");    
    }
}
//A shared flyweight implementation
class LargeRobot implements Robot
{    
    /*
    * Intrinsic state.    
    * It is not supplied by client.     
    * So, it is independent of the flyweight’s context.     
    * This can be shared across.
    * These data are often immutable.     */    
    
    private final String robotTypeCreated;    
    public LargeRobot()    {        
        robotTypeCreated="A large robot created";        
        System.out.print(robotTypeCreated);    
    }    
    
    // 暴露出对应的想要调用的功能供之后调用 
    @Override    
    public void showMe(String color)    {        
        System.out.print(" with " + color + " color");    
    }
}

//An unshared flyweight implementation
class FixedSizeRobot implements Robot
{    
    /*     
    * Intrinsic state.     
    * It is not supplied by client.     
    * So, it is independent of the flyweight’s context.     
    * This can be shared acorss.    
    */   
    
    private final String robotTypeCreated;    
    
    public FixedSizeRobot()    {        
        robotTypeCreated="A robot with a fixed size created";        
        System.out.print(robotTypeCreated);    
    }    
        
    // 暴露出对应的想要调用的功能供之后调用 
    @Override    
    //Ingoring the extrinsic state argument    
    //Since it is an unshared flyweight
    public void showMe(String color)    {        
        System.out.print(" with " + " blue (default) color");    
    }
}

class RobotFactory
{    
    static Map<String, Robot> robotFactory = new HashMap<String, Robot>();    
    public int totalObjectsCreated()    
    {        
        return robotFactory.size();    
    }     
    
    public static synchronized Robot getRobotFromFactory(String robotType) throws Exception {        
        Robot robotCategory = robotFactory.get(robotType);        
        
        // 在case中通过接收相应的String来生产对应的Robot    

        if(robotCategory==null)        
        {            
            switch (robotType)            
            {            
                case "small":                 
                System.out.println("We do not have Small Robot at present.So we are creating a small robot now.") ;
                robotCategory = new SmallRobot();                
                break;            
                
                case "large":                 
                System.out.println("We do not have Large Robot at present.So we are creating a large robot now.");
                robotCategory = new LargeRobot();
                break;

                case "fixed":                 
                System.out.println("We do not have fixed size at present. So we are creating a fixed size robot now.");
                robotCategory = new FixedSizeRobot();                
                break;

                default:                 
                throw new Exception(" Robot Factory can create only small ,large or fixed size robots");            
            }            
            
            robotFactory.put(robotType,robotCategory);
        }else{             
            System.out.print("\n \t Using existing "+ robotType +" robot and coloring it" );
            }        
            return robotCategory;
    }
}

public class FlyweightPatternExample {    
    public static void main(String[] args) throws Exception {        
        RobotFactory robotFactory = new RobotFactory();        
        System.out.println("\n***Flyweight Pattern Example ***\n");        
        Robot myRobot;        
        
        //Here we are trying to get 3 Small type robots        
        for (int i = 0; i < 3; i++)        
        {            
            myRobot = RobotFactory.getRobotFromFactory("small");            
            /* Not required to add sleep().But it is included to increase 
            the probability of getting a new random number            
            to see the variations in the output.             
            */            
            
            Thread.sleep(1000);            
            //The extrinsic property color is supplied by the client code.            
            myRobot.showMe(getRandomColor());        
        }
        int numOfDistinctRobots = robotFactory.totalObjectsCreated();
        System.out.println("\n Till now, total no of distinct robot objects created: " + numOfDistinctRobots);        
        
        //Here we are trying to get 5 Large type robots        
        for (int i = 0; i < 5; i++)
        {            
            myRobot = RobotFactory.getRobotFromFactory("large");            
            /* Not required to add sleep().But it is included to
            increase the probability of getting a new random number
            to see the variations in the output.             
            */            
            
            Thread.sleep(1000);            
            //The extrinsic property color is supplied by the client code.  
            myRobot.showMe(getRandomColor());
        }
        
        numOfDistinctRobots = robotFactory.totalObjectsCreated();
        System.out.println("\n Till now, total no of distinct robot objects created: " + numOfDistinctRobots);
        
        //Here we are trying to get 4 fixed sizerobots        
        for (int i = 0; i < 4; i++)        
        {            
            myRobot = RobotFactory.getRobotFromFactory("fixed");
            /*            
            Not required to add sleep().But it is included to            
            increase the probability of getting a new random number            
            to see the variations in the output.             
            */            
            
            Thread.sleep(1000);            
            //The extrinsic property color is supplied by the client code.            
            myRobot.showMe(getRandomColor());        
            }        
            numOfDistinctRobots = robotFactory.totalObjectsCreated();
            System.out.println("\n Till now, total no of distinct robot objects created: " + numOfDistinctRobots);
    }

    static String getRandomColor()
    {        
        Random r = new Random();         
        /* I am simply checking the random number generated that can be 
        either an even number or an odd number. And based on that we are 
        choosing the color. For simplicity, I am using only two colors-red 
        and green         
        */        
        
        int random = r.nextInt();        
        if (random % 2 == 0)
        { 
            return "red";        
        }else{ 
            return "green";
        }
    }
}

```

## 补充 

### 1.多线程造成的任何影响  
如果您在多线程环境中使用新运算符创建对象，则最终可能会得到多个不需要的对象（类似于单例模式）。补救方法类似于您在单例模式中处理多线程环境的方式  

### 2.使用享元设计模式有什么好处    
1.您可以减少可以相同控制的重物的内存消耗。  
You can reduce memory consumptions of heavy objects that can  be controlled identically.    

2.您可以减少系统中“完整但相似的对象”的总数  
You can reduce the total number of “complete but similar  objects” in the system    

3.我们可以提供一个集中的机制来控制许多 "虚拟 "对象的状态    
You can provide a centralized mechanism to control the states of  many “virtual” objects    

### 3.使用享元设计模式有哪些挑战    
1.在这种模式下，您需要花时间配置这些享元。配置时间会影响应用程序的整体性能  
In this pattern, you need to take the time to configure these  flyweights. The configuration time can impact the overall  performance of the application    

2.要创建享元，您需要从现有对象中提取一个通用模板类。这个额外的编程层可能很棘手，有时难以调试和维护。    
To create flyweights, you extract a common template class from  the existing objects. This additional layer of programming can be  tricky and sometimes hard to debug and maintain. 

3.您可以看到一个类的逻辑实例的行为不能与其他实例不同。  
You can see that logical instances of a class cannot behave  differently from other instances.  

4.享元模式通常与单例工厂实现结合使用，为了保护奇点/奇异性，需要额外的成本（例如，您可以选择同步方法或双重检查锁定，但它们都是昂贵的操作）。    
The flyweight pattern is often combined with singleton factory  implementation and to guard the singularity, additional cost is  required (e.g., you may opt for a synchronized method or double- checked locking, but each of them are costly operations). 

### 4.客户端如何处理这些享元的外部数据  
他们需要将信息（状态）传递给享元。客户端要么管理数据，要么即时计算它们  

### 5.我注意到单例模式和享元模式之间有一些相似之处。你能突出它们之间的主要区别吗   
单例模式可帮助您在系统中只维护一个必需的对象。换句话说，一旦创建了所需的对象，就不能再创建更多。您需要重用现有对象。    
The singleton pattern helps you maintain only one required object  in the system. In other words, once the required object is created,  you cannot create more. You need to reuse the existing object.  

享元模式通常关注大量相似（可能很重）的对象，因为它们可能会占用大块内存。因此，您尝试创建一组较小的模板对象，这些模板对象可以动态配置以完成重对象的创建。这些较小且可配置的对象称为享元。    
The flyweight pattern is generally concerned about a large  number of similar (which can be heavy) objects, because they  may occupy big blocks of memory. So, you try to create a smaller  set of template objects that can be configured on the fly to  complete the creation of the heavy objects. These smaller and  configurable objects are called flyweights.    

这些较小且可配置的对象称为享元。您可以在您的应用程序中重复使用它们，以显示您有许多大对象。这种方法可以帮助您减少大块内存的消耗。基本上，flyweights 使一个看起来像很多。
These smaller and  configurable objects are called flyweights. You can reuse them  in your application to appear that you have many large objects.  This approach helps you reduce the consumption of big chunks  of memory. Basically, flyweights make one look like many. 

享元在每个上下文中充当独立对象——它与未共享的对象实例无法区分。  
the flyweight acts as an  independent object in each context — it’s indistinguishable from an instance of the object that’s not shared. 


### 菜鸟教程补充    
优点：大大减少对象的创建，降低系统的内存，使效率提高。  

缺点：提高了系统的复杂度，需要分离出外部状态和内部状态，而且外部状态具有固有化的性质，不应该随着内部状态的变化而变化，否则会造成系统的混乱。    

使用场景： 1、系统有大量相似对象。 2、需要缓冲池的场景。    