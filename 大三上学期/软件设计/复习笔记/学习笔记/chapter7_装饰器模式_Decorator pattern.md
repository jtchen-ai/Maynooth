# Chapter7    
## PPT概述  

### Gof定义与概念   
动态地将附加职责附加到对象。装饰器为扩展功能提供了一种灵活的替代子类的方法  
Attach additional responsibilities to an object dynamically.  Decorators provide a flexible alternative to subclassing for  extending functionality

这种模式说的是，类必须是封闭的，可以修改，但对扩展是开放的；也就是说，可以在不影响现有功能的情况下增加新的功能    
当我们想为特定对象而不是整个类添加特殊功能时，这个概念非常有用  
在这个模式中，我们尝试使用对象**组合**的概念而不是继承  

因此，当我们掌握了这项技术后，我们可以在不影响底层类的情况下为对象添加新的职责  

### 例子    
假设你已经拥有一所房子。现在你决定在它上面再建一层。您可能不想更改底层（或现有楼层）的架构，但您可能希望在不影响现有架构的情况下更改新添加楼层的架构设计    

### 类图介绍    
![image.png](https://s2.loli.net/2022/10/20/ePTVEqgxpuhOk7Z.png)    

![image.png](https://s2.loli.net/2022/10/20/LFfmaIbS1zPG2sK.png)    

## 书籍示例和介绍   

### 代码实现    
```java
abstract class Component{
    public abstract void makeHouse();
}

class ConcreteCompenent extends Component{
    public void makeHouse(){
        System.out.println("Original House is complete. It is closed for modification");
    }
}

abstract class AbstractDecorator extends Component{
    protected Component component ; 
    public void setTheComponent(Component c){
        this.component = c ; 
    }

    public void makeHouse(){
        if(component != null){
            component.makeHouse();
        }
    }
}

// 利用装饰新增功能
class FloorDecorator extends AbstractDecorator {
    public void makeHouse()
    {
        super.makeHouse(); //基层的基本功能

        addFloor(); //按需新增的功能    
    }

    public void addFloor(){
        System.out.println("I am making an additional floor on top of it");
    }
}

class PaintDecoratoe extends AbstractDecorator
{
    public void makeHouse{
        super.makeHouse();

        System.out.println("Paint decorator is in action now");

        paintTheHouse();
    }

    private void paintTheHouse()
    {
        System.out.println("Now I am painting the House");
    }
}

//Test
public class Test{
    public static void main(String[] args){
        System.out.println("***Decorator pattern Demo***\n");        
        ConcreteComponent withoutDecorator = new ConcreteComponent();        
        withoutDecorator.makeHouse();        
        System.out.println("_________________"); 
        //Using a decorator to add floor        
        System.out.println("Using a Floor decorator now.");        
        FloorDecorator floorDecorator = new FloorDecorator();        
        floorDecorator.setTheComponent(withoutDecorator);
          floorDecorator.makeHouse();        
          System.out.println("_________________");      

          //Using a decorator to add floor to original house and then         
          //paint it.        
          System.out.println("Using a Paint decorator now.");        
          PaintDecorator paintDecorator = new PaintDecorator();        
          //Adding results from floor decorator        
          paintDecorator.setTheComponent(floorDecorator);        
          paintDecorator.makeHouse();       
           System.out.println("_________________");
    }
}

```

### 1.你能解释一下组合是如何促进继承不能实现的动态行为吗？  
我们知道，当派生类从父类继承时，它只会继承基类当时的行为。尽管不同的子类可以以不同的方式扩展基类/父类，但这种类型的绑定在编译时是已知的，因此选择本质上是静态的。但是您在示例中使用组合概念的方式可以让您尝试动态行为。当我们设计一个父类时，我们可能没有足够的了解我们的客户在以后的阶段可能想要什么样的额外责任。我们的约束是我们不应该经常修改现有的代码。在这种情况下，对象组合不仅超越了继承，还确保我们不会将错误引入现有架构。最后，在这种情况下，您必须记住关键设计原则之一：类应该对扩展开放，对修改关闭。

### 2.使用装饰器的主要优点是什么
1.现有结构未受影响，因此您不会在那里引入错误    
2.可以轻松地将新功能添加到现有对象中    
3.您不需要在初始设计阶段预测/实现所有支持的功能。您可以增量开发（例如，逐个添加装饰器对象以支持增量需求）。你必须承认一个事实，如果你先创建一个复杂的类，然后你尝试扩展功能，这将是一个乏味的过程

### 3.这种模式有什么缺点？  
我相信，如果你足够小心，没有明显的劣势。但是你必须意识到，如果你在系统中创建了太多的装饰器，将会很难维护和调试。因此，在这种情况下，它可能会造成不必要的混乱

### 4.为什么要创建一个职责单一的类？您可以创建一个可以简单地添加地板然后绘画的子类。在这种情况下，您最终会得到更少的子类。这种理解是否正确
如果你熟悉 SOLID 原则，你就知道有一个原则叫做单一职责。这个原则背后的想法是每个类都应该对软件中的单个功能部分负责。当您使用单一职责原则时，装饰器模式非常有效，因为您可以简单地动态添加/删除职责    

## 补充 

### 菜鸟教程补充    
**意图**：动态地给一个对象添加一些额外的职责。就增加功能来说，装饰器模式相比生成子类更为灵活。  

**主要解决**：一般的，我们为了扩展一个类经常使用继承方式实现，由于继承为类引入静态特征，并且随着扩展功能的增多，子类会很膨胀。  

**何时使用**：在不想增加很多子类的情况下扩展类。    

**关键代码**： 1、Component 类充当抽象角色，不应该具体实现。 2、修饰类引用和继承 Component 类，具体扩展类重写父类方法   

#### 实现类图   
![image.png](https://s2.loli.net/2022/10/20/1q6QysnzXDj3agZ.png)    

```java
public  interface Shape{
    void draw();
}

// 对应的，实现Shape接口的类    
public class Rectangle implements Shape {
 
   @Override
   public void draw() {
      System.out.println("Shape: Rectangle");
   }
}

public class Circle implements Shape {
 
   @Override
   public void draw() {
      System.out.println("Shape: Circle");
   }
}

// 创建实现了 Shape 接口的抽象装饰类    
public abstract class ShapeDecorator implements Shape {
   protected Shape decoratedShape;

    //只要将新的、实现Shape接口的新类传进来，就可以调用对应的新的功能
   public ShapeDecorator(Shape decoratedShape){
      this.decoratedShape = decoratedShape;
   }
 
   public void draw(){
      decoratedShape.draw();
   }  
}

// 创建了抽象类对应的实体装饰类 
public class RedShapeDecorator extends ShapeDecorator {
 
   public RedShapeDecorator(Shape decoratedShape) {
      super(decoratedShape);     
   }
 
   @Override
   public void draw() {
        //每次都在decoratedShape的基础上（完成之后）增加新的对应的功能
      decoratedShape.draw();         
      setRedBorder(decoratedShape);
   }
 
   private void setRedBorder(Shape decoratedShape){
      System.out.println("Border Color: Red");
   }
}

// 测试
public class DecoratorPatternDemo {
   public static void main(String[] args) {
 
      Shape circle = new Circle();
      ShapeDecorator redCircle = new RedShapeDecorator(new Circle());
      ShapeDecorator redRectangle = new RedShapeDecorator(new Rectangle());

      System.out.println("Circle with normal border");
      circle.draw();
 
      System.out.println("\nCircle of red border");
      redCircle.draw();
 
      System.out.println("\nRectangle of red border");
      redRectangle.draw();
   }
}

```

#### 优缺点  
**优点**：装饰类和被装饰类可以独立发展，不会相互耦合，装饰模式是继承的一个替代模式，装饰模式可以动态扩展一个实现类的功能

**缺点**：多层装饰比较复杂  