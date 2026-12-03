# Chapter1  
## PPT概述  

### Gof定义与概念   
确保一个类只有一个实例，并提供一个全局访问点	
Ensure a class only has one instance, and provide a global point of access to it	

1.一个类不能有多个实例。一旦创建了，下次就只能使用现有的实例了	
2.这种方法有助于你在一个集中的系统中限制不必要的对象的创建	
3.这种方法也促进了维护的便利性	

### 例子	
在一些特定的软件系统中，你可能更喜欢只使用一个文件系统来集中管理资源。另外，这种模式还可以实现一个缓存机制	

### 类图介绍    
![image.png](https://s2.loli.net/2022/09/30/A1gz8GLiXDChrjU.png)	

![image.png](https://s2.loli.net/2022/09/30/i1lgw7HbKofht32.png)	

## 书籍示例和介绍   
单例模式主要分为饿汉式和懒汉式

### Lazy	
我们先介绍懒汉式(lazy)如下：	
```java
final class MakeACaptain
{
	private static MakeACaptain captain; //利用static来存储单例	
	//We make the constructor private to prevent the use of "new"
	static int numberOfInstance=0;

	private MakeACaptain() { 
		//构造方法是private,这意外着它不能直接被new出来，需要用对应的方法，比如这里的getCaptain()来得到	
		numberOfInstance++;
		System.out.println("Number of instances at this moment="+ numberOfInstance);
		}	

   public static synchronized MakeACaptain getCaptain()
   //public static  MakeACaptain getCaptain()
   //这里使用了synchronized保证了线程安全	
    { 
	        
			// Lazy initialization
			//如果之前存储的captain为空，则生成一个
			//否则，告知使用者“之前已经生成过了，直接去获取”
	    	 if (captain == null) 
	    	 { 
				captain = new MakeACaptain();	    	 
				System.out.println("New captain is elected for your team."); 
	    	 } 
	    	 else
	    	 { 
				System.out.print("You already have a captain for your team.");
				System.out.println("Send him for the toss.");
	         } 
			//最终结果总是会得到captain
			return captain;	    	 
	  }
}


public class SingletonPatternExample {
	public static void main(String[] args) {
		System.out.println("***Singleton Pattern Demo***\n");		
		System.out.println("Trying to make a captain for your team:");
		//Constructor is private.We cannot use "new" here.
		MakeACaptain c1 = MakeACaptain.getCaptain();		
		System.out.println("Trying to make another captain for your team:");
		MakeACaptain c2 = MakeACaptain.getCaptain();
			if (c1 == c2)
			{
				System.out.println("c1 and c2 are same instance.");
			}
		DatabaseConnection connection = DatabaseConnection.getInstance();
				ResultSet rs = connection.sql("select id, name from table_1");
	}
}

```

## Eager
饿汉式则倾向于直接再一开始，就把对应的instance生成，后续使用的时候，直接得到instance	
```java
class MakeACaptain
{
    //Early initialization
    private static final MakeACaptain captain = new MakeACaptain();      
	//在开始声明captain的时候，直接完成初始化	

    //We make the constructor private to prevent the use of "new"  
    private MakeACaptain() 
    {
    	System.out.println("A captain is elected for your team."); 
    }

    public static MakeACaptain getCaptain()
    { 
    	System.out.println("You have a captain for your team."); 
    	return captain;
    }
    public static void dummyMethod()
    { 
    	System.out.println("It is a dummy method");    	
    }    
}

public class EagerInitializationExample {
	public static void main(String[] args) {
		System.out.println("***Singleton Pattern Demo With Eager Initialization***\n");
		MakeACaptain.dummyMethod();
		/*System.out.println("Trying to make a captain for your team:");
		MakeACaptain c1 = MakeACaptain.getCaptain();		
		System.out.println("Trying to make another captain for your team:");
		MakeACaptain c2 = MakeACaptain.getCaptain();
			if (c1 == c2) 
			{ 
				System.out.println("c1 and c2 are same instance."); 
			}*/
	}
}
```

饿汉式的主要优缺点如下：	
1.它简单明了；它与lazy相反，但仍然是线程安全的	
2.当应用程序处于执行模式时，它的延迟比较小，因为所有东西都已经加载到内存中	

3.相对的，应用程序需要更长的时间来启动（与lazy相比），因为需要先加载所有内容	

## 补充 
**1.Lazy Initialization**	
简单地说，Lazy Initialization是一种技术，通过它你可以延迟对象的创建过程。它说你应该在需要时才创建一个对象。当你处理昂贵的创建对象的过程时，这种方法会很有帮助。	

**2.我什么时候应该考虑单例模式？**	
模式的使用取决于特定的用例。但总的来说，您可以考虑使用单例模式来实现集中式管理系统、维护公共日志文件、维护多线程环境中的线程池、实现缓存机制或设备驱动程序等等	

3.被作为getInstance() 的方法，其需要使用同步锁 synchronized (Singleton.class) 防止多线程同时进入造成 instance 被多次实例化	

**4.DCL:双检锁**	
这种方式比较复杂，但其采用了双锁机制，使得程序可以在多线程的情况下保持安全和高性能	
```java
public class Singleton {  
    private volatile static Singleton singleton;  
    private Singleton (){}  
    public static Singleton getSingleton() {  
    if (singleton == null) {  
        synchronized (Singleton.class) {  
            if (singleton == null) {  
                singleton = new Singleton();  
            }  
        }  
    }  
    return singleton;  
    }  
}
```

**5.枚举法**	
实现单例模式的最佳方法。它不仅能避免多线程同步问题，而且还自动支持序列化机制，防止反序列化重新创建新的对象，绝对防止多次实例化。		
也不能通过 reflection attack 来调用私有构造方法。	

```java
public enum Singleton {  
    INSTANCE;  
    public void whateverMethod() {  
    }  
}	
```

**小结**	
一般而言，推荐使用懒汉式来实现；如果有特殊需求，则按具体情况考虑	