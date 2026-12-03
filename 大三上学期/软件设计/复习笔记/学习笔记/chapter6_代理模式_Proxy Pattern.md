# Chapter6  
## PPT概述  

### Gof定义与概念   
为另一个对象提供一个代理或占位符，以控制对它的访问  
Provide a surrogate or placeholder for another object to control access to it       

代理基本上是预期对象的替代品。由于许多因素，访问原始对象并不总是可能的。例如，创建成本高、需要保护、位于远程位置等。代理设计模式在类似的情况下帮助我们。当客户端处理代理对象时，它假定它正在与实际对象对话。因此，在这种模式中，您可能希望使用一个可以作为其他东西的接口的类    

A proxy is basically a substitute for an intended object. Access tothe original object is not always possible due to many factors. Forexample, it is expensive to create, it is in need of being secured, itresides in a remote location, and so forth. The proxy designpattern helps us in similar contexts. When a client deals with aproxy object, it assumes that it is talking to the actual object. So,in this pattern, you may want to use a class that can perform as aninterface to something else 

### 例子    
在课堂上，当学生缺席时，他最好的朋友可能会在点名时模仿他的声音，试图为他的朋友争取出席。    

在编程世界中，创建复杂对象（重对象）的多个实例是昂贵的。因此，无论何时需要，您都可以创建多个指向原始对象的代理对象。这种机制还可以帮助节省您的系统/应用程序内存。 ATM 可以实现此模式来保存可能存在于远程服务器上的银行信息的代理对象    

### 类图介绍    
![image.png](https://s2.loli.net/2022/10/19/MSPLxCrQoAYh2ij.png)    

![image.png](https://s2.loli.net/2022/10/19/LW3P4TSG8EhwH5i.png)    

## 书籍示例和介绍   

### 代码实现    
```java 
package jdp2e.proxy.demo;

// Abstract class Subject
abstract class Subject
{
	public abstract void doSomeWork();
}

// ConcreteSubject class
class ConcreteSubject extends Subject
{
	@Override
	public void doSomeWork() 
	{
		System.out.println("doSomeWork() inside ConcreteSubject is invoked.");
	}
}

/**
 * @author sarcarv
 * Proxy Class:It will try to invoke the doSomeWork() 
 * of a ConcreteSubject instance *
 */
class Proxy extends  Subject
{
	static Subject cs;
	@Override
	public void doSomeWork() 
	{
		System.out.println("Proxy call happening now...");
		//Lazy initialization:We'll not instantiate until the method is called
		if (cs == null)
		{
			cs = new ConcreteSubject();			
		}
		cs.doSomeWork();

	}
}

/**
 * @author sarcarv
 * The client is talking to a ConcreteSubject instance 
 * through a proxy method.
 */
public class ProxyPatternExample {
	public static void main(String[] args) {
		System.out.println("***Proxy Pattern Demo***\n");
		Proxy px = new Proxy();
		px.doSomeWork();	

	}
}
```

## 补充 
### 1.有哪些不同种类的代理  
远程代理 Remote Proxy:隐藏位于不同地址空间中的实际对象。     
虚拟代理 Virtual Proxy:执行优化技术，例如根据需求创建重对象   
保护代理 Protection Proxy:处理不同的访问权限 
智能参考 Smart Reference:当客户端访问对象时执行额外的内务处理工作。一个典型的操作是计算在特定时刻对实际对象的引用数 

### 2.另外一种代替实现方案：    
```java
package jdp2e.proxy.questions_answers;


//Abstract class Subject
abstract class Subject
{
	public abstract void doSomeWork();
}
//ConcreteSubject class
class ConcreteSubject extends Subject
{
	@Override
	public void doSomeWork() 
	{
		System.out.println("doSomeWork() inside ConcreteSubject is invoked");
	}
}

/**
 * @author sarcarv
 * Proxy Class
 * It will try to invoke the doSomeWork() of a ConcreteSubject instance *
 */
class Proxy extends  Subject
{
	static Subject cs;

	static int count=0;//A counter to track the number of instances
    //在这里利用count来记录代理调用的次数   

	public Proxy()
	{
		//Instantiating inside the constructor
		cs = new ConcreteSubject();
		count ++;
	}

	@Override
	public void doSomeWork() 
	{
		System.out.println("Proxy call happening now...");
		//Lazy initialization:We'll not instantiate until the method is called
		/*if (cs == null)
		{
			cs = new ConcreteSubject();
			count ++;
		}*/
		cs.doSomeWork();
	}
}

/**
 * @author sarcarv
 * The client is talking to a ConcreteSubject instance 
 * through a proxy method.
 */
public class ProxyPatternQuestionsAndAnswers {
	public static void main(String[] args) {
		//System.out.println("***Proxy Pattern Demo without lazy instantiation***\n");
		System.out.println("***Proxy Pattern Demo with lazy instantiation***\n");
		Proxy px = new Proxy();
		px.doSomeWork();
		//2nd proxy instance
		Proxy px2 = new Proxy();
		px2.doSomeWork();

		System.out.println("Instance Count="+Proxy.count);
	}
}

```

### 3.Modified Version  
修改的版本增加了对权限用户的支持功能    

```java
package jdp2e.proxy.modified.demo;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

//Abstract class Subject
abstract class Subject
{
	public abstract void doSomeWork();
}
//ConcreteSubject class
class ConcreteSubject extends Subject
{
	@Override
	public void doSomeWork() 
	{
		System.out.println("doSomeWork() inside ConcreteSubject is invoked.");
	}
}

/**
 * @author sarcarv
 * Proxy Class:It will try to invoke the doSomeWork() 
 * of a ConcreteSubject instance *
 */
class ModifiedProxy extends  Subject
{
	static Subject cs;
	//String[] registeredUsers;
	String currentUser;
	List<String> registeredUsers;
	//Or, simply create this mutable list in one step
	//List<String> registeredUsers=new ArrayList<String>(Arrays.asList( "Admin","Rohit","Sam"));
	public ModifiedProxy(String currentUser)
	{
		//Registered users are Admin, Rohit and Sam only.
		registeredUsers = new ArrayList<String>();
		registeredUsers.add("Admin");
		registeredUsers.add("Rohit");
		registeredUsers.add("Sam");		
		this.currentUser = currentUser;
	}
	@Override
	public void doSomeWork() 
	{
		System.out.println("\n Proxy call happening now...");
		System.out.println(currentUser+" wants to invoke a proxy method.");
		if (registeredUsers.contains(currentUser))
		{
			//Lazy initialization:We'll not instantiate until the method is called
			if (cs == null)
			{
				cs = new ConcreteSubject();				
			}
			//Allow the registered user to invoke the method
			cs.doSomeWork();
		}
		else
		{
			System.out.println("Sorry "+ currentUser+ " , you do not have access rights.");
		}
	}
}

/**
 * @author sarcarv
 * The client is talking to a ConcreteSubject instance 
 * through a proxy method.
 */
public class ModifiedProxyPatternExample {

	public static void main(String[] args) {
		System.out.println("***Modified Proxy Pattern Demo***\n");
		//Admin is an authorized user
		ModifiedProxy px1 = new ModifiedProxy("Admin");
		px1.doSomeWork();
		//Robin is an unauthorized user
		ModifiedProxy px2 = new ModifiedProxy("Robin");
		px2.doSomeWork();

	}

}

```

### 4.代理模式的缺点    
如果您在实施过程中足够小心，则利大于弊，但是 
1.您可以提出对响应时间的担忧。由于您不是直接与实际对象对话，因此通过这些代理的响应时间可能会更长    
2.您需要为代理维护额外的代理    
3.代理可以隐藏对象的实际响应，这可能会在特殊情况下造成混乱  

### 5.代理模式主要解决的问题	
在直接访问对象时带来的问题，比如说：要访问的对象在远程的机器上。在面向对象系统中，有些对象由于某些原因（比如对象创建开销很大，或者某些操作需要安全控制，或者需要进程外的访问），直接访问会给使用者或者系统结构带来很多麻烦，我们可以在访问此对象时加上一个对此对象的访问层。

### 6.代理模式的优点	
1、职责清晰	
2、高扩展性	
3、智能化	
4、如果编写得当且保证正确，那么它几乎不会带来问题	
5、代理模式能将代理对象与真实被调用的目标对象分离,从而保护了目标对象，即客户端 与实际的目标对象之间没有关联 
6、降低耦合: 在一定程度上, 降低了系统耦合性
7、增强目标对象 : 代理类可以在目标对象基础上,添加新的功能	