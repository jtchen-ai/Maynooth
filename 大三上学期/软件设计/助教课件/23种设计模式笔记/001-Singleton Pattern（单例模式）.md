---
tags:
  - 设计模式
  - java
  - CS264
url: https://www.runoob.com/design-pattern/singleton-pattern.html
---
这种模式涉及到一个单一的类，该类负责创建自己的对象，同时确保<mark style="background: #FFB8EBA6;">只有单个对象被创建</mark>。这个类提供了一种访问其唯一的对象的方式，可以直接访问，不需要实例化该类的对象。

**意图**：保证一个类仅有一个实例，并提供一个访问它的全局访问点。
**主要解决**：一个全局使用的类频繁地创建与销毁。
**何时使用**：当您想控制实例数目，节省系统资源的时候。
**如何解决**：判断系统是否已经有这个单例，如果有则返回，如果没有则创建。
**关键代码**：构造函数是私有的。

**优点：**
- 1、在内存里只有一个实例，减少了内存的开销，尤其是频繁的创建和销毁实例（比如管理学院首页页面缓存）。
- 2、避免对资源的多重占用（比如写文件操作）。
**缺点**：
没有接口，不能继承，与单一职责原则冲突，一个类应该只关心内部逻辑，而不关心外面怎么样来实例化。

---
**参考书籍**：Java Design Patterns_ A Hands-On Experience 2nd Edition
# GoF Definition
Ensure a class only has **<font color="#2dc26b">one instance</font>**, and provide a global point of access to it.

# Concept
A class cannot have multiple instances. Once created, the next time onward, you use only the existing instance. This approach helps you restrict unnecessary object creations in a <font color="#2dc26b">centralized system</font>. The approach also promotes easy <font color="#2dc26b">maintenance</font>.

# code（lazy initialization）
```java
package designPatterns.singletonPattern;  
  
final class Captain  
{  
    private static Captain captain;  
    //We make the constructor private to prevent the use of "new"  
    private Captain() { }  
    public static synchronized Captain getCaptain()  
    {  
        // Lazy initialization  
        if (captain == null)  
        {  
            captain = new Captain();  
            System.out.println("New captain is elected for your team.");  
        }  
        else  
        {  
            System.out.print("You already have a captain for your team.");  
            System.out.println("Send him for the toss.");  
        }  
        return captain;  
    }  
}
```

```java
package designPatterns.singletonPattern;  
  
public class SingletonPatternExample {  
    public static void main(String[] args) {  
        System.out.println("***Singleton Pattern Demo***\n");  
        System.out.println("Trying to make a captain for your team:");  
        //Constructor is private.We cannot use "new" here.  
        //Captain c3 = new Captain();//error        
        Captain captain1 = Captain.getCaptain();  
        System.out.println("Trying to make another captain for your team:");  
        Captain captain2 = Captain.getCaptain();  
        if (captain1 == captain2)  
        {  
            System.out.println("captain1 and captain2 are same instance.");  
        }  
    }  
}
```
这里用到了惰性初始化（[[Lazy Initialization]]）

# code(Eager Initialization)

```java
class Captain  
{  
    //Early initialization  
    private static final Captain captain = new Captain();  
    //We make the constructor private to prevent the use of "new"  
    private Captain()  
    {  
        System.out.println("A captain is elected for your team.");  
    }  
    /* Global point of access.The method getCaptain() is a public static   
   method*/  
    public static Captain getCaptain()  
    {  
        System.out.println("You have a captain for your team.");  
        return captain;  
    }  
}
```
## 优缺点分析：
- 优点：1、straightforward and cleaner。2、仍然线程安全。3、当程序处于执行状态时，它的延迟速度较小（因为所有内容都加载在内存中）
- 缺点：启动速度较慢，因为所有东西都needs to be loaded first（即使他在应用中不一定被用到）

# 什么时候用
Use of a pattern depends on particular use cases. But in general, you can consider singleton patterns to implement a <font color="#2dc26b">centralized management system</font>, to <font color="#2dc26b">maintain a common log file</font>, to <font color="#2dc26b">maintain thread pools in a multithreaded environment</font>, to <font color="#2dc26b">implement caching mechanism or device drivers</font>, and so forth.

UML图
![[CS264_homework1_1]]

# 应用情景
[[CS264_homework1_3]]
[[CS264_experiment1_1]]
[[CS264_experiment1_2]]

[[002-Prototype Pattern（原型模式）]]