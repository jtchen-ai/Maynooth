# Chapter5  
## PPT概述  

### Gof定义与概念   
提供用于创建相关或依赖对象系列的**接口**，而无需指定它们的具体类。  
Provide an interface for creating families of related or dependent objects without specifying their concrete classes.   

这基本上是一个工厂的工厂，提供了比工厂方法模式更高一层的抽象。这种模式可以帮助**我们在不改变使用它们的代码的情况下互换特定的实现，甚至在运行时也是如此**    

这种模式提供了一种封装一组具有共同主题的独立工厂的方法。这里一个类**不直接创建对象**；相反，它将任务委托给工厂对象,简单工厂方法模式创建一组相关对象。类似地，由于**抽象工厂基本上是工厂的工厂**，它返回创建一组相关对象的工厂   

### 示例    
假设我们用两张不同的桌子装饰我们的房间：一张是木头的，一张是钢的。对于木桌，我们需要拜访木匠，而对于另一张桌子，我们需要去金属店。两者都是餐桌工厂，所以根据我们的需求，我们决定我们需要什么样的工厂    

为了理解这种模式，我将扩展工厂方法模式中的需求。在工厂方法模式中，我们有两个工厂：一个创建狗，另一个创建老虎。但是现在，您想进一步对狗和老虎进行分类。您可以通过这些工厂选择家畜（狗或老虎）或野生动物（狗或老虎）；为了满足这个需求，我介绍了两个具体的工厂：WildAnimalFactory 和 PetAnimalFactory。 WildAnimalFactory 负责创建野生动物， PetAnimalFactory 负责创建家养动物或宠物    

### 类图介绍    
![image.png](https://s2.loli.net/2022/10/05/5JZT42KcedlFHrj.png)    

我将在我们的实现中遵循类似的结构。所以，在下面的实现中，我使用了两个具体的工厂：WildAnimalFactory 和 PetAnimalFactory。他们负责具体产品、狗和老虎的创作。 WildAnimalFactory 创建野生动物（野狗和野生老虎），PetAnimalFactory 创建驯养宠物（宠物狗和宠物老虎）。供您参考，参与者及其角色总结如下。   

AnimalFactory: An interface that is treated as the abstract factory in  the following implementation.   
一个在下面的实现中，被视为抽象工厂的接口	

WildAnimalFactory: A concrete factory that implements  AnimalFactory interface. It creates wild dogs and wild tigers.   
实现创建“野生动物”这一类别的接口的工厂，负责生产野生狗和野生老虎	

PetAnimalFactory: Another concrete factory that implements the  AnimalFactory interface. It creates pet dogs and pet tigers.    
类似的，实现创建“宠物动物”这一类别的接口的工厂	

Tiger and Dog: Two interfaces that are treated as abstract products in  this example.   
两个接口，它们定义了抽象的两个产品	

PetTiger, PetDog, WildTiger, and WildDog: The concrete products in  the following implementation.
四个具体的、实现了对应接口的产品	

![image.png](https://s2.loli.net/2022/10/05/FqjeUVW6QAws7Oh.png)    

![image.png](https://s2.loli.net/2022/10/05/v3mKsrzhfQe1lgT.png)    

## 书籍示例和介绍   

### 代码实现    
```java
package jdp2e.abstractfactory.demo;

//对应的产品的接口，及其实现部分=======================
interface Dog
{
	void speak();        
	void preferredAction();
}

interface Tiger
{
	void speak();        
	void preferredAction();
}

//Types of Dogs-wild dogs and pet dogs
class WildDog implements Dog
{
	@Override
	public void speak() 
	{
		System.out.println("Wild Dog says loudly: Bow-Wow.");

	}
	@Override
	public void preferredAction()
	{
		System.out.println("Wild Dogs prefer to roam freely in jungles.\n");

	}
}
class PetDog implements Dog
{
	@Override
	public void speak() 
	{
		System.out.println("Pet Dog says softly: Bow-Wow.");		
	}
	@Override
	public void preferredAction()
	{
		System.out.println("Pet Dogs prefer to stay at home.\n");

	}        
}
//Types of Tigers-wild tigers and pet tigers
class WildTiger implements Tiger
{
	@Override
	public void speak()
	{
		System.out.println("Wild Tiger says loudly: Halum.");

	}
	@Override
	public void preferredAction()
	{
		System.out.println("Wild Tigers prefer hunting in jungles.\n");

	}
}
class PetTiger implements Tiger
{
	@Override
	public void speak() 
	{
		System.out.println("Pet Tiger says softly: Halum.");

	}
	@Override
	public void preferredAction()
	{
		System.out.println("Pet Tigers play in the animal circus.\n");
	}        
}
//对应的产品的接口，及其实现部分=======================


//抽象工厂，其定义了两个方法，分别需要返回Dog类产品和Tiger类产品(野生和宠物)	
//Abstract Factory
interface AnimalFactory
{
	Dog createDog();
	Tiger createTiger();
}

// 实现了AnimalFactory 的野生动物工厂，其负责返回WildDog和WildTiger	
//Concrete Factory-Wild Animal Factory
class WildAnimalFactory implements AnimalFactory
{
	@Override
	public Dog createDog()
	{
		return new WildDog();
	}
	@Override
	public Tiger createTiger()
	{
		return new WildTiger();
	}

}

//同理创建Pet工厂	
//Concrete Factory-Pet Animal Factory
class PetAnimalFactory implements AnimalFactory
{
	@Override
	public Dog createDog() 
	{
		return new PetDog();
	}
	@Override
	public Tiger createTiger() 
	{
		return new PetTiger();
	}
}


//测试用客户端	
//Client
class AbstractFactoryPatternExample {

	public static void main(String[] args) {
		AnimalFactory myAnimalFactory;
		Dog myDog;
		Tiger myTiger;
		System.out.println("***Abstract Factory Pattern Demo***\n");
		
		//创建工厂，此时创建的是Wild工厂
		myAnimalFactory = new WildAnimalFactory();
		//利用该工厂来得到第一条Dog	
		myDog = myAnimalFactory.createDog();            
		myDog.speak();
		myDog.preferredAction();

		//同理用Wild工厂创建WildTiger	
		//Making a wild tiger through WildAnimalFactory
		myTiger = myAnimalFactory.createTiger();        
		myTiger.speak();
		myTiger.preferredAction();

		System.out.println("******************");

		//对应的，新建一个不同的工厂，此时的工厂为Pet工厂
		//所以利用其生产出来的Animal，都是Pet系列的Animal	
		myAnimalFactory = new PetAnimalFactory();

		myDog = myAnimalFactory.createDog();            
		myDog.speak();
		myDog.preferredAction();

		//Making a pet tiger through PetAnimalFactory
		myTiger = myAnimalFactory.createTiger();        
		myTiger.speak();
		myTiger.preferredAction();

	}

}
```

## 补充 
### 书籍问答	
**1.抽象工厂模式的挑战**	
抽象工厂的任何变化都会迫使我们传播具体工厂的修改。如果您遵循将程序说成接口而不是实现的设计理念，那么您需要为此做好准备。这是开发人员始终牢记的关键原则之一。在大多数情况下，开发人员不想改变他们的抽象工厂 	
整体架构可能看起来很复杂。此外，在某些情况下调试会变得很棘手	

**2.简单工厂，工厂方法，抽象工厂的区别**	
![image.png](https://s2.loli.net/2022/10/05/9xZ7hUw6jLnYHar.png)	
![image.png](https://s2.loli.net/2022/10/05/cdSOQ7xt3DVqeyC.png)	
![image.png](https://s2.loli.net/2022/10/05/dyu845PbUtipWLM.png)	

**3.我们也可以为了一些目的来改变构造参数，比如下面的Modify版本就自定义了动物的颜色**	
> 实质上，就是修改了对应实现的类的构造函数，以及和它有关的对于工厂	

```java
package jdp2e.abstractfactory.questions_answers;

interface Dog
{
	void speak();        
	void preferredAction();
}

interface Tiger
{
	void speak();        
	void preferredAction();
}

//Types of Dogs-wild dogs and pet dogs
class WildDog implements Dog
{
	@Override
	public void speak() 
	{
		System.out.println("Wild Dog says loudly: Bow-Wow.");

	}
	@Override
	public void preferredAction()
	{
		System.out.println("Wild Dogs prefer to roam freely in jungles.\n");

	}
}
class PetDog implements Dog
{
	@Override
	public void speak() 
	{
		System.out.println("Pet Dog says softly: Bow-Wow.");		
	}
	@Override
	public void preferredAction()
	{
		System.out.println("Pet Dogs prefer to stay at home.\n");

	}        
}
//Types of Tigers-wild tigers and pet tigers
class WildTiger implements Tiger
{
	public WildTiger(String color) 
	{
		System.out.println("A wild tiger with "+ color+ " is created.");
	}
	@Override
	public void speak()
	{
		System.out.println("Wild Tiger says loudly: Halum.");

	}
	@Override
	public void preferredAction()
	{
		System.out.println("Wild Tigers prefer hunting in jungles.\n");

	}
}
class PetTiger implements Tiger
{
	public PetTiger(String color) 
	{
		System.out.println("A pet tiger with "+ color+ " is created.");
	}
	@Override
	public void speak() 
	{
		System.out.println("Pet Tiger says softly: Halum.");

	}
	@Override
	public void preferredAction()
	{
		System.out.println("Pet Tigers play in the animal circus.\n");
	}        
}

//Abstract Factory
interface AnimalFactory
{
	Dog createDog();
	Tiger createTiger(String color);
}
//Concrete Factory-Wild Animal Factory
class WildAnimalFactory implements AnimalFactory
{
	@Override
	public Dog createDog()
	{
		return new WildDog();
	}
	@Override
	public Tiger createTiger(String color)
	{
		return new WildTiger(color);
	}

}
//Concrete Factory-Pet Animal Factory
class PetAnimalFactory implements AnimalFactory
{
	@Override
	public Dog createDog() 
	{
		return new PetDog();
	}
	@Override
	public Tiger createTiger(String color)
	{
		return new PetTiger(color);
	}
}
//Client

class AbstractFactoryPatternModifiedExample {
	    public static void main(String[] args) {
		AnimalFactory myAnimalFactory;
		Dog myDog;
		Tiger myTiger;
		System.out.println("***Abstract Factory Pattern Demo***\n");
		//Making a wild dog through WildAnimalFactory
		myAnimalFactory = new WildAnimalFactory();
		myDog = myAnimalFactory.createDog();            
		myDog.speak();
		myDog.preferredAction();
		//Making a wild tiger through WildAnimalFactory
		//myTiger = myAnimalFactory.createTiger();
		myTiger = myAnimalFactory.createTiger("white and black stripes");        
		myTiger.speak();
		myTiger.preferredAction();

		System.out.println("******************");

		//Making a pet dog through PetAnimalFactory		
		myAnimalFactory = new PetAnimalFactory();		
		myDog = myAnimalFactory.createDog();            
		myDog.speak();
		myDog.preferredAction();
		//Making a pet tiger through PetAnimalFactory
		myTiger = myAnimalFactory.createTiger("golden and cinnamon stripes");        
		myTiger.speak();
		myTiger.preferredAction();

	}

}
```	

### 菜鸟教程补充	
**1.优缺点**	
优点：当一个产品族中的多个对象被设计成一起工作时，它能保证客户端始终只使用同一个产品族中的对象。	
缺点：产品族扩展非常困难，要增加一个系列的某一产品，既要在抽象的 Creator 里加代码，又要在具体的里面加代码。		