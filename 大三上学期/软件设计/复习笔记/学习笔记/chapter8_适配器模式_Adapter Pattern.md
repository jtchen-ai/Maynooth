# Chapter8    
## PPT概述  

### Gof定义与概念   
将一个类的接口转换为客户期望的另一个接口。适配器允许类一起工作，否则由于接口不兼容而无法工作    

Convert the interface of a class into another interface that clients  expect. Adapter lets classes work together that could not otherwise  because of incompatible interfaces   

### 例子    
在国际旅行中的电源插座适配器/交流电源适配器中可以看到这种模式的一个非常常见的用途。当接受美国电源的电子设备（例如笔记本电脑）可以插入欧洲电源插座时，这些适配器充当中间人。考虑另一个例子。假设你需要给你的手机充电，但是你看到总机和你的充电器不兼容。在这种情况下，您可能需要使用适配器。或者，可以考虑为某人翻译语言的翻译人员在现实生活中遵循这种模式。 

### 类图介绍    
![image.png](https://s2.loli.net/2022/10/24/28JEbHgfodYWziL.png)    

![image.png](https://s2.loli.net/2022/10/24/XfPlKUZ9saxoMed.png)    

## 书籍示例和介绍   
### 基础实现    
```java
class Rectangle
{    
    public double length;    
    public double width;
}

class Calculator
{    
    public double getArea(Rectangle rect){        
        return rect.length * rect.width;    
    }
}

class Triangle
{    
    public double base;//base    
    public double height;//height    
    public Triangle(int b, int h){
        this.base = b;
        this.height = h;    
    }
}

class CalculatorAdapter
{    
    public double getArea(Triangle triangle){        
        Calculator c = new Calculator();        
        Rectangle rect = new Rectangle();        
        //Area of Triangle=0.5*base*height        
        rect.length = triangle.base;        
        rect.width = 0.5 * triangle.height;        
        return c.getArea(rect);    
    }
}


class AdapterPatternExample {    
    public static void main(String[] args) {        
        System.out.println("***Adapter Pattern Demo***\n");        CalculatorAdapter calculatorAdapter = new CalculatorAdapter();        Triangle t = new Triangle(20,10);         
        System.out.println("Area of Triangle is " + calculatorAdapter.getArea(t) + " Square unit");    
    }
}
```

### 修改版实现  
您刚刚看到了适配器设计模式的一个非常简单的示例。但是，如果您想严格遵循面向对象的设计原则，您可能需要修改实现，因为您已经了解到，您应该始终更喜欢使用接口，而不是使用具体的类。所以，牢记这个关键原则，让我们修改实现。  

![image.png](https://s2.loli.net/2022/10/24/fFQTJcur7RhNzaS.png)    

![image.png](https://s2.loli.net/2022/10/24/JGkVMoXeqcH21wR.png)    

```java
import java.util.ArrayList;
import java.util.List;


//矩形的接口，定义了“矩形”的方法（包括信息打印和计算）  
interface RectInterface
{    
    void aboutRectangle();    
    double calculateAreaOfRectangle();
}

class Rectangle implements RectInterface
{    
    //实现了对应接口的矩形class 
    public double length;    
    public double width;    
    public Rectangle(double length, double width){
        this.length = length;        
        this.width = width;    
    }    
        
        @Override    
    public void aboutRectangle() 
    {         
        System.out.println("Rectangle object with length: "+ this.length +" unit and width :" +this.width+ " unit.");    
    }    

    @Override    
    public double calculateAreaOfRectangle(){
            return length * width;    
    }
}

//同理设置的三角形接口和对应实现      
interface TriInterface
{    
    void aboutTriangle();    
    double calculateAreaOfTriangle();
}


class Triangle implements TriInterface
{    
    public double base;//base    
    public double height;//height    

    public Triangle(double base, double height){        
        this.base = base;        
        this.height = height;   
        }    
        
        @Override    
        public void aboutTriangle() {
            System.out.println("Triangle object with base: "+ this.base +" unit and height :" +this.height+ " unit.");    
        }    
    
        @Override    
        public double calculateAreaOfTriangle() { 
            return 0.5 * base * height;    
        }
}
/*TriangleAdapter is implementing RectInterface.
 So, it needs to implement all the methods defined
in the target interface.*/

// 这个接口的意义是进行"三角形"->"矩形"的转接，因此继承的接口应该是矩形的接口RectInterface  
class TriangleAdapter implements RectInterface
{   
    Triangle triangle;    
    public TriangleAdapter(Triangle t)
    {       
        this.triangle = t;
    }

    @Override    
    public void aboutRectangle() {        
        triangle.aboutTriangle();    
    }    
    
    @Override    
    public double calculateAreaOfRectangle() {
        return triangle.calculateAreaOfTriangle();    
    }
}

//Test
class ModifiedAdapterPatternExample {    
    public static void main(String[] args) {        
        System.out.println("***Adapter Pattern Modified Demo***\n");        
        Rectangle rectangle = new Rectangle(20, 10);         
        System.out.println("Area of Rectangle is :  "+ rectangle.calculateAreaOfRectangle()+" Square unit.");        
        Triangle triangle = new Triangle(10,5);         
        System.out.println("Area of Triangle is : "+triangle.calculateAreaOfTriangle()+ " Square unit.");        

        // adapter接收一个三角形，并在之后以矩形的计算方式计算面积，这就是“适配”    
        RectInterface adapter = new TriangleAdapter(triangle);        //Passing a Triangle instead of a Rectangle         
        System.out.println("Area of Triangle using the triangle adapter is : "+getArea(adapter)+" Square unit.");         
        //Some Additional code (Optional) to show the power of adapter         
        //pattern         

        List<RectInterface> rectangleObjects = new ArrayList<RectInterface>();        
        rectangleObjects.add(rectangle);        
        //rectangleObjects.add(triangle);//Error        
        rectangleObjects.add(adapter);//Ok        
        System.out.println("");        
        System.out.println("*****Current objects in the system are:******");
        for(RectInterface rectObjects:rectangleObjects){            
            rectObjects.aboutRectangle();        
            }    
        }    
    
        /*getArea(RectInterface r) method  does not know that through 
        TriangleAdapter, it is getting a Triangle  object instead of a 
        Rectangle object*/    
        static double getArea(RectInterface r){
            return r.calculateAreaOfRectangle();    
        }
}

```

### 书本补充内容    
#### 适配器类型 
GoF 解释了两种类型的适配器：对象适配器 object adapters 和 类适配器class adapters       
**Objetc Adapter**  
对象适配器通过对象组合进行适配，如图 8-6 所示。到目前为止讨论的适配器是对象适配器的一个示例 

![image.png](https://s2.loli.net/2022/10/24/iBSbpPORuyYInTq.png)    

在我们的例子中，TriangleAdapter是实现RectInterface（目标接口）的适配器。三角形是适应者接口。该适配器持有adaptee实例 

因此，如果您遵循 triangleadapter 类的主体，您可以得出结论，要创建对象适配器，您需要遵循这些一般准则     
1.你的类需要**实现目标接口（适应接口）**。如果目标是抽象类，则需要对其进行扩展
2.在构造函数中涉及您正在适应的类，并将**对它的引用存储在实例变量**中    
3.重写接口方法以委托您正在适应的类的相应方法    

**Class Adapter**   
类适配器通过子类化来适应。他们是多重继承的推动者。但是您知道，在 Java 中，不支持通过类进行多重继承。 （您**需要接口**来实现多重继承的概念。）   

图8-7显示了类适配器的典型类图，它支持多重继承   
![image.png](https://s2.loli.net/2022/10/24/Mu2D9QPWrhg5ZbA.png)    

#### 1.如何在 Java 中实现类适配器设计模式？ 
您可以子类化现有类并实现所需的接口。例如，如果您想在修改后的实现中使用类适配器而不是对象适配器，那么您可以使用以下代码  
```java
class TriangleClassAdapter extends Triangle implements RectInterface
{    
    public TriangleClassAdapter(double base, double height){        
        super(base, height);    
    }    
    
    @Override    
    public void aboutRectangle(){
        aboutTriangle();    
    }    
    
    @Override
    public double calculateAreaOfRectangle(){        
        return calculateAreaOfTriangle(); 
    }
}

```

但请注意，您不能总是应用这种方法。例如，考虑何时 Triangle 类是最终类（因此，您不能从它派生）。除了这种情况，当你注意到你需要适配接口中没有指定的方法时，你会再次被阻塞。因此，在这种情况下，对象适配器很有用    

#### 2.这种模式有什么缺点   
我没有看到任何大的挑战。我相信您可以使适配器的工作变得简单明了，但您可能需要编写一些额外的代码。但回报是巨大的——特别是对于那些无法更改但您仍然需要使用它们以保持其稳定性的遗留系统  

## 补充 
### 菜鸟教程简介    
适配器模式（Adapter Pattern）是作为两个不兼容的接口之间的桥梁。这种类型的设计模式属于结构型模式，它结合了两个独立接口的功能。
这种模式涉及到一个单一的类，该类负责加入独立的或不兼容的接口功能    

### 优缺点  
优点： 
1、可以让任何两个没有关联的类一起运行。     
2、提高了类的复用。     
3、增加了类的透明度。    
4、灵活性好。   

缺点： 
1、过多地使用适配器，会让系统非常零乱，不易整体进行把握。比如，明明看到调用的是 A 接口，其实内部被适配成了 B 接口的实现，一个系统如果太多出现这种情况，无异于一场灾难。因此如果不是很有必要，可以不使用适配器，而是直接对系统进行重构。 

2.由于 JAVA 至多继承一个类，所以至多只能适配一个适配者类，而且目标类必须是抽象类。   