# Chapter  
## PPT概述  

### Gof定义与概念   
定义一个用于创建对象的接口，但让子类决定要实例化哪个类。工厂方法允许类将实例化推迟到子类    

Define an interface for creating an object, but let subclasses decide which class to instantiate. Factory method lets a class defer instantiation to subclasses 

在这里，你以一个抽象的创建者类（creator）开始你的开发，它定义了应用程序的基本结构。从这个抽象类派生出来的子类执行实际的实例化过程。

### 例子    
考虑一家汽车制造公司，该公司生产不同型号的汽车并经营良好。根据汽车的型号，制造和组装不同的零件。公司应该为客户在不久的将来可以选择更好的模型的变化做好准备。如果公司需要为只需要一些新功能的新模型进行全新设置，则可能会极大地影响其利润率。因此，公司应该以这样的方式建立工厂，它也可以为即将推出的车型生产零件。  

### 类图介绍    
![image.png](https://s2.loli.net/2022/10/05/J2gayXhenlwFIYR.png)    

![image.png](https://s2.loli.net/2022/10/05/lcmtQhTbJSZrRnw.png)    

## 书籍示例和介绍   

### 代码示例_普通       
```java

package jdp2e.factorymethod.demo;

interface Animal
{
	// 最开始的Animal接口定义了动物应该有的方法	 
	void speak();
	void preferredAction();
}


// 相关的类实现对应的接口	
class Dog implements Animal
{
	public void speak()
	{
		System.out.println("Dog says: Bow-Wow.");
	}
	public void preferredAction()
	{
		System.out.println("Dogs prefer barking...\n");
	}
}

class Tiger implements Animal
{
	public void speak()
	{
		System.out.println("Tiger says: Halum.");
	}
	public void preferredAction()
	{
		System.out.println("Tigers prefer hunting...\n");
	}
}


//抽象类AnimaFactory定义了了之后的工厂该如何创建对应的工厂	
abstract class AnimalFactory
{
	public abstract Animal createAnimal();        
	// 这个抽象类定义的方法返回的都是"Animal"，也就是extends该抽象类的子类
	// 其都有一个方法来得到实现Animal接口的类	
}


class DogFactory extends AnimalFactory
{
	public Animal createAnimal()
	{
		//Dog工厂专注于"生产Dog"，因此所返回的就是一个新new出来的Dog()	
		return new Dog();               
	}
}


class TigerFactory extends AnimalFactory
{
	public Animal createAnimal()
	{
		//Tiger工厂同理	
		return new Tiger();
	}
}

class FactoryMethodPatternExample {
	public static void main(String[] args) {
		System.out.println("***Factory Pattern Demo***\n");

		// Creating a Tiger Factory 
		AnimalFactory tigerFactory =new TigerFactory();
		//生成一个工厂，且指定其为Tiger工厂	

		// 随后利用该工厂来生成对应的类	
		// Creating a tiger using the Factory Method
		Animal aTiger = tigerFactory.createAnimal();

		aTiger.speak();
		aTiger.preferredAction();

		// Creating a DogFactory
		AnimalFactory dogFactory = new DogFactory();
		
		// Creating a dog using the Factory Method 
		Animal aDog = dogFactory.createAnimal();

		aDog.speak();
		aDog.preferredAction();
	}
}

```

### 代码示例_Modified   
在这个实现中，AnimalFactory 类是一个抽象类。因此，让我们利用抽象类的优势。假设您希望子类遵循可以从其父（或基）类强加的规则，我们可以这么设计    

简单来说，就是在负责生产Animal的抽象类的class中，增加更多限制	
比如下面的版本中，在生产Animal之后，会使其先进行speak()和preferredAction()一次	

```java
package jdp2e.factorymethod.modified.demo;

interface Animal
{
	void speak();
	void preferredAction();
}

class Dog implements Animal
{
	public void speak()
	{
		System.out.println("Dog says: Bow-Wow.");
	}
	public void preferredAction()
	{
		System.out.println("Dogs prefer barking...\n");
	}
}

class Tiger implements Animal
{
	public void speak()
	{
		System.out.println("Tiger says: Halum.");
	}
	public void preferredAction()
	{
		System.out.println("Tigers prefer hunting...\n");
	}
}

abstract class AnimalFactory
{
    public Animal makeAnimal()
    {
    	System.out.println("I am inside makeAnimal() of AnimalFactory.You cannot ignore my rules.");

        Animal animal = createAnimal();
        animal.speak();
        animal.preferredAction();
        return animal;
    }    

	public abstract Animal createAnimal();        
}
class DogFactory extends AnimalFactory
{
	public Animal createAnimal()
	{
		//Creating a Dog
		return new Dog();               
	}
}
class TigerFactory extends AnimalFactory
{
	public Animal createAnimal()
	{
		//Creating a Tiger
		return new Tiger();
	}
}
class ModifiedFactoryMethodPatternExample {
	public static void main(String[] args) {
		System.out.println("***Modified Factory Pattern Demo***\n");
		// Creating a Tiger Factory 
		AnimalFactory tigerFactory =new TigerFactory();
		// Creating a tiger using the Factory Method
		Animal aTiger = tigerFactory.makeAnimal();
		//aTiger.speak();
		//aTiger.preferredAction();

		// Creating a DogFactory
		AnimalFactory dogFactory = new DogFactory();
		// Creating a dog using the Factory Method 
		Animal aDog = dogFactory.makeAnimal();
		//aDog.speak();
		//aDog.preferredAction();
	}
}

```

## 补充 
### 书本问答	
1.工厂方法模式的好处和坏处		
您正在分离可以变化的代码和不变的代码（即，使用简单工厂模式的优势仍然存在）	

你的代码不是紧密耦合的；因此，您可以随时在系统中添加新的类，而无需修改现有架构。因此，您遵循了“封闭修改，开放扩展 closed for modification but open for extension ”的原则(即开放封闭原则)		

但同时，如果你需要处理大量的类，那么你可能会遇到维护开销的问题	

### 菜鸟教程补充	
**优点：**	 
1、一个调用者想创建一个对象，只要知道其名称就可以了。 	
2、扩展性高，如果想增加一个产品，只要扩展一个工厂类就可以。 	
3、屏蔽产品的具体实现，调用者只关心产品的接口。	

**缺点：**	
每次增加一个产品时，都需要增加一个具体类和对象实现工厂，使得系统中类的个数成倍增加，在一定程度上增加了系统的复杂度，同时也增加了系统具体类的依赖。这并不是什么好事	

**小结：**	
作为一种创建类模式，在任何需要生成复杂对象的地方，都可以使用工厂方法模式。	
有一点需要注意的地方就是复杂对象适合使用工厂模式，而简单对象，特别是只需要通过 new 就可以完成创建的对象，无需使用工厂模式。	
如果使用工厂模式，就需要引入一个工厂类，会增加系统的复杂度		