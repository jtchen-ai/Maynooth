# Chapter3  
## PPT概述  

### Gof定义与概念   
**GoF Definition**  
将复杂对象的构造与其表示分离，以便相同的构造过程可以创建不同的表示	
Separate the construction of a complex object from its representation so that the same construction processes can create different representations

**概念**    
构建器模式对于创建具有多个部分的复杂对象很有用。对象的创建机制应该独立于这些部分。施工过程并不关心这些部件是如何组装的。相同的构造过程必须允许我们创建对象的不同表示	

> 多个对象有着不同的部分/表现，但创建的时候，我们并不关心每个部件是如何组装的，只关心组装哪些部件，它们是什么		

**例子**    
为了完成计算机订单，根据客户的喜好组装不同的部件（例如，一个客户可以选择配备 Intel 处理器的 500 GB 硬盘，而另一个客户可以选择配备 AMD 处理器的 250 GB 硬盘）。	

当我们想要将一种文本格式转换为另一种文本格式（例如，RTF 到 ASCII 文本）时，可以使用构建器模式	

### 类图介绍    
![image.png](https://s2.loli.net/2022/09/27/GSFKnPHc3Q9aiyw.png)	

![image.png](https://s2.loli.net/2022/09/27/tyFioWSGsmxgnIQ.png)	

## 书籍示例和介绍   
### 前置	
在此示例中，我们有以下参与者：Builder、Car、MotorCycle、Product 和 Director。前三个非常简单； Car 和 MotorCycle 是具体的类，它们实现了 Builder 接口。 Builder 用于创建 Product 对象的一部分，其中 Product 表示正在构建的复杂对象。		

> Builder是接口，Car、MotorCycle是实现它的具体类，Builder 用于创建 Product 对象的一部分

由于 Car 和 MotorCycle 是 Builder 接口的具体实现，因此它们需要实现 Builder 接口中声明的方法。这就是为什么他们需要为 startUpOperations()、buildBody()、insertWheels()、addHeadlights()、endOperations() 和 getVehicle() 方法提供主体。前五种方法很简单。它们用于在开始（或结束）执行操作、构建车身、插入车轮和添加前照灯。 getVehicle() 返回最终产品。在这种情况下，Director 负责使用 Builder 接口构建这些产品的最终表示。 （参见 GoF 定义的结构）。请注意，Director 正在调用相同的construct() 方法来创建不同类型的车辆。	

### 实现代码	
```java
package jdp2e.builder.demo;

import java.util.LinkedList;

//建造者对应的接口，不同样式的建造者都应该实现它们
interface Builder
{
	void startUpOperations();
	void buildBody();
	void insertWheels();
	void addHeadlights();
	void  endOperations();

	/*The following method is used to retrieve the object that is constructed.*/
	Product getVehicle();//得到最终的产品	
}
//--------------------------


//实现Builder接口，用于构造Car的建造者	
//在每一步的实现时，都将对应的部分add到Product部分中组装	
class Car implements Builder
{
	//基本要素	
    private String brandName;
    private Product product;
    public Car(String brand)
    {
        product = new Product();
        this.brandName = brand;
    }

	//开始根据对应的要求进行建造	
    public void startUpOperations()
    {   
    	//Starting with brand name
        product.add(String.format("Car model is :%s",this.brandName));
    }
    public void buildBody()
    {
        product.add("This is a body of a Car");
    }
    public void insertWheels()
    {
        product.add("4 wheels are added");
    }       

    public void addHeadlights()
    {
        product.add("2 Headlights are added");
    }
    public void endOperations()
    {   //Nothing in this case
    }

	//根据上面的流程，得到一个组装好的Car
	//需要时根据该方法返回
    public Product getVehicle()
    {
        return product;
    }	
}

//----------------------

//同理编写 Motorcycle class
class MotorCycle implements Builder
{
    private String brandName;
    private Product product;        
    public MotorCycle(String brand)
    {
        product = new Product();
        this.brandName = brand;
    }
    public void startUpOperations()
    {   //Nothing in this case
    }

    public  void buildBody()
    {
        product.add("This is a body of a Motorcycle");
    }

    public void insertWheels()
    {
        product.add("2 wheels are added");
    }
    
    public void addHeadlights()
    {
        product.add("1 Headlights are added");
    }
    public void endOperations()
    {
        //Finishing up with brand name
        product.add(String.format("Motorcycle model is :%s", this.brandName));
    }
    public Product getVehicle()
    {
        return product;
    }
}

// Product class 
class Product
{
   /* You can use any data structure that you prefer. 
	I have used LinkedList<String> in this case.*/
    private LinkedList<String> parts;
    public Product()
    {
        parts = new LinkedList<String>();
    }

    public void add(String part)
    {
       //Adding parts
        parts.addLast(part);
    }

    public void showProduct()
    {
		//展示各部分细节	
    	System.out.println("\nProduct completed as below :");
        for (String part: parts)
        System.out.println(part);
    }
}
//-------------------------------

// Director class 
class Director
{
    Builder builder;
    // Director knows how to use the builder and the sequence of steps.
    public void construct(Builder builder)
    {
		// 开始构造的时候，按照不同Builder的实现，从而构造出不同的产品	
		// 但是它们的构造步骤都是一样的
		//startUpOperations -> buildBody -> insertWheels -> addHeadlights -> endOperations

        this.builder = builder;
        builder.startUpOperations();
        builder.buildBody();
        builder.insertWheels();
        builder.addHeadlights();
        builder.endOperations();        
    }
}
//---------------------------------


//下面是测试部分	
public class BuilderPatternExample {

	public static void main(String[] args) {
		System.out.println("***Builder Pattern Demo***");
        Director director = new Director();

        Builder fordCar = new Car("Ford");
        Builder hondaMotorycle = new MotorCycle("Honda");

        // Making Car
		//通过调用director，并传入对应的builder(这里就是Car)而得到对应的Car
        director.construct(fordCar);
		//组装完毕后得到product
        Product p1 = fordCar.getVehicle();
        p1.showProduct();
                    
        //Making MotorCycle 同理
        director.construct(hondaMotorycle );
        Product p2 = hondaMotorycle.getVehicle();
        p2.showProduct();
	}
}

```

## 补充  
**您多次提到不同的步骤。您能否演示一个使用不同的变体和步骤创建最终产品的实现？**	
Modified Illustration:
在涉及代码之前，先说明修改版本和原版的区别：	
1.在这个修改后的实现中，只考虑Car作为最终产品作为演示		

2.创建了具有以下属性的定制汽车：启动消息 (startUpMessage)、流程完成消息 (endOperationsMessage)、汽车的车身材料 (bodyType)、汽车上的车轮数 (noOfWheels) 和汽车上的大灯数量 (noOfHeadLights)	

3.客户端代码在此实现中扮演着指挥者(即之前的director)的角色。

![image.png](https://s2.loli.net/2022/09/27/SmcqPX47UvV9Hth.png)	


**代码实现**	
```java
package jdp2e.builder.demo;

//The common interface
interface ModifiedBuilder
{
	/*All these methods return type is ModifiedBuilder.
	* This will help us to apply method chaining */
	// 相关接口的返回值都被设置为 ModifiedBuilder , 以便之后的连接	
	ModifiedBuilder startUpOperations(String startUpMessage);
	ModifiedBuilder buildBody(String bodyType);
	ModifiedBuilder insertWheels(int noOfWheels);
	ModifiedBuilder addHeadlights(int noOfHeadLights);
	ModifiedBuilder endOperations(String endOperationsMessage);


	//而下面的方法则是连接各个部分，并得到最终产品	
	/*Combine the parts and make the final product.*/
	ProductClass constructCar();
	//Optional method:To get the already constructed object
	ProductClass getConstructedCar();
}
//-----------------------------------------------------------------


//Car class
class CarBuilder implements ModifiedBuilder
{
	private String startUpMessage="Start building the product";//Default start-up message
	private String  bodyType="Steel";//Default body
	private int noOfWheels=4;//Default number of wheels
	private int  noOfHeadLights=2;//Default number of head lights
	private String  endOperationsMessage="Product creation completed";//Default finish up message
	ProductClass product;

	//开始实现接口
	@Override
	public ModifiedBuilder startUpOperations(String startUpMessage) 
	{
		this.startUpMessage=startUpMessage;
		return this;
		//return this是因为该类本身就是实现了 ModifiedBuilder 的类	
		//返回后还可以接着步骤继续连接和自定义制作步骤	
	}

	//下面的方法同理
	@Override
	public ModifiedBuilder buildBody(String bodyType) 
	{
		this.bodyType=bodyType;
		return this;
	}

	@Override
	public ModifiedBuilder insertWheels(int noOfWheels) 
	{
		this.noOfWheels=noOfWheels;		
		return this;
	}

	@Override
	public ModifiedBuilder addHeadlights(int noOfHeadLights) 
	{
		this.noOfHeadLights=noOfHeadLights;
		return this;
	}
	@Override
	public ModifiedBuilder endOperations(String endOperationsMessage) 
	{	this.endOperationsMessage=endOperationsMessage;
	return this;
	}


	//--------------------------------------------
	//开始连接各个部分，得到产品		
	@Override
	public ProductClass constructCar() {

		product= new ProductClass(this.startUpMessage,this.bodyType,this.noOfWheels,this.noOfHeadLights,this.endOperationsMessage);

		//Product作为最终结果的类，通过接收对应的参数而得到我们想要的产品	

		return product;
	}

	@Override
	public ProductClass getConstructedCar() 
	{		
		return product;
	}	
}

//Product class 
final class ProductClass
{
	private String startUpMessage;	
	private String  bodyType;
	private int noOfWheels;
	private int  noOfHeadLights;
	private String  endOperationsMessage;
	
	//得到最终唱片的构造器
	//(实际上就是在这部分接收各个组件的结果，然后合在一起)
	public ProductClass(final String startUpMessage, String bodyType, int noOfWheels, int noOfHeadLights,
			String endOperationsMessage) {
		this.startUpMessage = startUpMessage;
		this.bodyType = bodyType;
		this.noOfWheels = noOfWheels;
		this.noOfHeadLights = noOfHeadLights;
		this.endOperationsMessage = endOperationsMessage;
	}
	/*There is no setter methods used here to promote immutability.
	Since the attributes are private and there is no setter methods, the keyword "final"
	is not needed to attach with the attributes.
	 */	
	@Override
	public String toString() {
		return "Product Completed as:\n startUpMessage=" + startUpMessage + "\n bodyType=" + bodyType + "\n noOfWheels="
				+ noOfWheels + "\n noOfHeadLights=" + noOfHeadLights + "\n endOperationsMessage=" + endOperationsMessage
				;
	}

}


//测试部分	
//Director class 
public class BuilderPatternModifiedExample {

	public static void main(String[] args) {
		System.out.println("***Modified Builder Pattern Demo***");
		/*Making a custom car (through builder)
		  Note the steps:
		  Step1:Get a builder object with required parameters
		  Step2:Setter like methods are used.They will set the optional fields also.
		  Step3:Invoke the constructCar() method to get the final car.
		 */
		
		//-------------
		//下面组装第一种Car，我们可以看到它的组装步骤和内容都是自定义的
		//想要Product -> New 对应的builder -> 按照想要的步骤和内容进行组装 -> 得到结果
		final ProductClass customCar1 = new CarBuilder().addHeadlights(5)
				.insertWheels(5)
				.buildBody("Plastic")
				.constructCar();
		

		System.out.println(customCar1);
		System.out.println("--------------");
		/* Making another custom car (through builder) with a different 
		 * sequence and steps.
		 */

		//一样的，我们可以使用这种方式得到另外一种组装的Car
		ModifiedBuilder carBuilder2=new CarBuilder();
		final ProductClass customCar2 = carBuilder2.insertWheels(7)
				.addHeadlights(6)
				.startUpOperations("I am making my own car")
				.constructCar();		
		System.out.println(customCar2);
		System.out.println("--------------");

		/*customCar2 = carBuilder2.insertWheels(70)//error because customCar2 is final
				.addHeadlights(6)
				.startUpOperations("I am making my own car")
				.constructCar();		
		System.out.println(customCar2);	*/
		//Verifying the getConstructedCar() method
		final ProductClass customCar3=carBuilder2.getConstructedCar();		
		System.out.println(customCar3);

	}
}
```	