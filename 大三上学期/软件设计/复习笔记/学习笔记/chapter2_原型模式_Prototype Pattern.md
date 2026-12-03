# Chapter2  
## PPT概述  

### Gof定义与概念   
**GoF Definition**  
使用原型实例指定要创建的对象的种类，并通过复制此原型来创建新对象    
Specify the kinds of objects to create using a prototypical instance, and create new objects by copying this prototype  

**概念**    
一般来说，从头开始创建一个新实例是一项昂贵的操作，使用原型模式，您可以通过复制或克隆现有实例的实例来创建新实例。这种方法节省了从头开始创建新实例的时间和金钱    

> 简单来说，就是利用原型模式，以“克隆”来取代重新创建，以节省开销    

**例子**    
假设一群人决定庆祝他们的朋友罗恩的生日。他们去面包店买蛋糕。为了让它与众不同，他们要求卖家在蛋糕上写下“生日快乐罗恩”。从卖家的角度来看，他并没有制造任何新型号。他已经定义了模型，每天按照相同的流程制作许多蛋糕（看起来都一样），最后通过一些小改动让每个蛋糕变得特别

假设您有一个非常稳定的应用程序。将来，您可能希望通过一些小的修改来更新应用程序。因此，您从原始应用程序的副本开始，进行更改并进一步分析。    

### 类图介绍    
![image.png](https://s2.loli.net/2022/09/27/XRyts9iuLPHTj57.png)    

![image.png](https://s2.loli.net/2022/09/27/yK71kAIfOveVRCD.png)    

## 书籍示例和介绍   
### 前置
在这里我们运用一个示例  

在这里，BasicCar 是一个基本原型。 Nano 和 Ford 是实现了 BasicCar 中定义的 clone() 方法的具体原型。在这个例子中，我们创建了一个具有默认价格（印度货币）的 BasicCar 类。稍后，我们修改每个型号的价格。 PrototypePatternExample.java 是此实现中的客户端。  

![image.png](https://s2.loli.net/2022/09/27/lgbfSra7U3RQwxT.png)    

### 实现代码    
最初的类如下：  
```java
package jdp2e.prototype.demo;
import java.util.Random;

public abstract class BasicCar implements Cloneable
{

    // 最初的变量和属性，已经对应的get方法  
	public String modelName;
	public int basePrice,onRoadPrice;

	public String getModelname() {
		return modelName;
	}
	public void setModelname(String modelname) {
		this.modelName = modelname;
	}

    // 随机得到一个数值作为价格
	public static int setAdditionalPrice()
	{
		int price = 0;
		Random r = new Random();
		//We will get an integer value in the range 0 to 100000
		int p = r.nextInt(100000);
		price = p;
		return price;
	}

    //通过实现Clone方法来方便后续的复制 
	public BasicCar clone() throws CloneNotSupportedException
	{
		return  (BasicCar)super.clone();
	}	
}
```

克隆修改的类如下：  
```java
class Ford extends BasicCar 
{
	//A base price for Ford
    //Ford的初始价格，这是不变的    
	public int basePrice=100000;
	public Ford(String m)
	{
		modelName = m;
	}  

    //对于clone方法进行重写，注意此时返回的是Ford类（也就是BasicCar的子类） 
	@Override
	public BasicCar clone() throws CloneNotSupportedException 
	{
		return (Ford)super.clone();		
	}
}
```

```java
//与Ford类似的，对Nano进行操作  

package jdp2e.prototype.demo;

class Nano extends BasicCar 
{
	//A base price for Nano
	public int basePrice=100000;
    public Nano(String m)
    {
        modelName = m;
    }   
	@Override	
	public BasicCar clone() throws CloneNotSupportedException 
	{
		 return (Nano)super.clone();
		 //return this.clone();
	}
}
```

测试：
```java
package jdp2e.prototype.demo;

public class PrototypePatternExample
{
	public static void main(String[] args) throws CloneNotSupportedException{
		System.out.println("***Prototype Pattern Demo***\n");
		BasicCar nano = new Nano("Green Nano") ;
		nano.basePrice=100000;

		BasicCar ford = new Ford("Ford Yellow");
		ford.basePrice=500000;        

		BasicCar bc1;
		//Nano
		bc1 = nano; // 显然二者不是同一个东西

        //之后利用clone,由basicCar来创建不同的车辆  
		bc1 = nano.clone();
		//Price will be more than 100000 for sure
		bc1.onRoadPrice = nano.basePrice+BasicCar.setAdditionalPrice();
		System.out.println("Car is: "+ bc1.modelName+" and it's price is Rs."+bc1.onRoadPrice);

		//Ford            
		bc1 =ford.clone();
		//Price will be more than 500000 for sure
		bc1.onRoadPrice = ford.basePrice+BasicCar.setAdditionalPrice();
		System.out.println("Car is: "+ bc1.modelName+" and it's price is Rs."+bc1.onRoadPrice);        
	}
}
```

## 补充 
**1.浅拷贝和深拷贝之间的区别是什么？**  
浅拷贝创建一个新对象，然后将各种字段值从原始对象复制到新对象。因此，它也称为逐字段复制。如果原始对象包含对其他对象的任何引用作为字段，则这些对象的引用将复制到新对象中（即，您不创建这些对象的副本）。  

让我们试着用一个简单的图表来理解这个机制。假设我们有一个对象 X1，并且它引用了另一个对象 Y1。进一步假设对象 Y1 具有对对象 Z1 的引用。
（X1来自Y1，Y1来自Z1）
![](https://s2.loli.net/2022/09/27/Zl9q7oONuzmkIv8.png)

这时候，我们在进行一个X2的复制，即，使用 X1 的浅拷贝，创建了一个新对象 X2；它还引用了 Y1。
![image.png](https://s2.loli.net/2022/09/27/lGHcF3LkavxoTUq.png)    

这就是**浅拷贝**，X2作为X1的拷贝，其同样引用Y1（二者来自同一个原始对象，逐字段复制）    

那么，什么是深拷贝呢？  
对于 X1 的深层副本，将创建一个新对象 X3。 X3 具有对新对象 Y3 的引用，该对象实际上是 Y1 的副本。此外，Y3 反过来又引用了另一个新对象 Z3，它是 Z1 的副本   
![image.png](https://s2.loli.net/2022/09/27/Ab8E5pygMS9sP3f.png)    

在深拷贝中，**新对象与原始对象完全分离。对一个对象所做的任何更改都不应反映在另一个对象上。**要在 Java 中创建深层副本，您可能需要覆盖 clone() 方法，然后继续。此外，深拷贝很昂贵，因为您需要创建附加对象。   

**2.如何选择两种拷贝方式**  
浅拷贝速度更快，成本更低。如果您的目标对象只有原始字段，那总是更好。    
深拷贝既昂贵又缓慢。但是，如果您的目标对象包含许多引用其他对象的字段，这将很有用。  