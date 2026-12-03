---
tags:
  - 设计模式
  - java
  - CS264
---
原型模式（Prototype Pattern）是用于创建重复的对象，同时又能保证性能。这种类型的设计模式属于创建型模式，它提供了一种创建对象的最佳方式之一。
这种模式是实现了一个原型接口，该接口用于创建当前对象的克隆。当直接创建对象的代价比较大时，则采用这种模式。例如，一个对象需要在一个高代价的数据库操作之后被创建。我们可以缓存该对象，在下一个请求时返回它的克隆，在需要的时候更新数据库，以此来减少数据库调用。
**优点：** 1、性能提高。 2、逃避构造函数的约束。
**缺点：** 1、配备克隆方法需要对类的功能进行通盘考虑，这对于全新的类不是很难，但对于已有的类不一定很容易，特别当一个类引用不支持串行化的间接对象，或者引用含有循环结构的时候。 2、必须实现 Cloneable 接口。

---
**参考书籍**：Java Design Patterns_ A Hands-On Experience 2nd Edition
# GoF Definition
Specify the kinds of objects to create using a <font color="#2dc26b">prototypical instance</font>, and create new objects by <font color="#2dc26b">copying this prototype</font>.

# Concept
In general, creating a new instance from scratch is a costly operation. Using the prototype pattern, you can create new instances by copying or cloning an instance of an existing one. This approach saves both time and money in creating a new instance from scratch.

# code
```java 
import java.util.Random;  
  
public abstract class BasicCar implements Cloneable  
{  
    public String modelName;  
    public int basePrice,onRoadPrice;  
    public String getModelname() {  
        return modelName;  
    }  
    public void setModelname(String modelname) {  
        this.modelName = modelname;  
    }  
    public static int setAdditionalPrice()  
    {  
        int price = 0;  
        Random r = new Random();  
        //We will get an integer value in the range 0 to 100000  
        int p = r.nextInt(100000);  
        price = p;  
        return price;  
    }  
    @Override  
    public BasicCar clone() throws CloneNotSupportedException  
    {  
        return (BasicCar)super.clone();  
    }  
}
```

```java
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

```java
class Ford extends BasicCar  
{  
    //A base price for Ford  
    public int basePrice=100000;  
    public Ford(String m)  
    {  
        modelName = m;  
    }  
    @Override  
    public BasicCar clone() throws CloneNotSupportedException  
    {  
        return (Ford)super.clone();  
    }  
}
```

```java
public class PrototypePatternExample  
{  
    public static void main(String[] args) throws  
            CloneNotSupportedException  
    {  
        System.out.println("***Prototype Pattern Demo***\n");  
        BasicCar nano = new Nano("Green Nano") ;  
        nano.basePrice=100000;  
        BasicCar ford = new Ford("Ford Yellow");  
        ford.basePrice=500000;  
        BasicCar bc1;  
        //Nano  
        bc1 =nano.clone();  
        //Price will be more than 100000 for sure  
        bc1.onRoadPrice = nano.basePrice+BasicCar.setAdditionalPrice();  
        System.out.println("Car is: "+ bc1.modelName+" and it's price is Rs."+bc1.onRoadPrice);  
                //Ford  
                bc1 =ford.clone();  
        //Price will be more than 500000 for sure  
        bc1.onRoadPrice = ford.basePrice+BasicCar.setAdditionalPrice();  
        System.out.println("Car is: "+ bc1.modelName+" and it's price is Rs."+bc1.onRoadPrice);  
    }
```
此处用的是shallow copy（见[[Shallow Copy and Deep Copy]])

# advantage
-  It is useful when creating an instance of a class is a complicated (or boring) process. Instead, you can focus on other key activities.
-  You can include or discard products at runtime.
-  You can create new instances at a cheaper cost.

# 用例
参考：
[[CS264_experiment2-1]]
[[CS264_experiment2-2]]
[[CS264_experiment2-3]]
[[CS264_homework2_2]]

[[003-Builder Pattern（建造者模式）]]