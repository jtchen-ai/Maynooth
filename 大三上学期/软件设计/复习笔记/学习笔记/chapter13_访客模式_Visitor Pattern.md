# Chapter13   
## PPT概述  

### Gof定义与概念   
表示要对对象结构的元素执行的操作。 Visitor 允许您定义一个新操作，而无需更改它所操作的元素的类   
Represent an operation to be performed on the elements of an object structure. Visitor lets you define a new operation without changing the classes of the elements on which it operates    

此模式可帮助您在对象上添加新操作而无需修改相应的类，尤其是当您的操作经常更改时。理想情况下，访问者定义特定于类的方法，这些方法与该类的对象一起工作以支持新功能  
This pattern helps you add new operations on the objects without modifying the corresponding classes, especially when your operations change very often. Ideally, visitors define class-specific methods, which work with an object of that class to support new functionalities    

在这里，您将算法与对象结构分开，并使用新的层次结构添加新的操作。因此，这种模式可以支持开闭原则（类、函数、模块等实体允许扩展但不允许修改）。    
Here you separate an algorithm from an object structure, and you add new operations using a new hierarchy. Therefore, this pattern can support the open/close principle (extension is allowed but modification is disallowed for entities like class, function, modules, etc.). 

### 例子    
当公共 API 需要支持插入操作时，此模式非常有用。然后，客户端可以在一个类（与访问类）上执行他们的预期操作，而无需修改源   

### 类图介绍    
#### Base
![image.png](https://s2.loli.net/2022/11/15/b8FZYpunEotd6OJ.png)    

![image.png](https://s2.loli.net/2022/11/15/lAkWBDG3Lp1OgUu.png)    

#### Modified   
您已经看到了访问者设计模式的一个非常简单的示例。但是，当您将它与复合模式结合使用时，您可以发挥这种设计模式的真正威力（参见第 11 章）。因此，让我们研究一个需要结合复合模式和访问者模式的场景。

![image.png](https://s2.loli.net/2022/11/15/xn27LBMstS6PDcA.png)    

![image.png](https://s2.loli.net/2022/11/15/QwG1JsLuWXbaSER.png)    

## 书籍示例和介绍   
### Java实现    
建议结合“菜鸟教程实现” 一起看    

```java
interface OriginalInterface {
    //The following method has a Visitor argument.
    // 定义了接收Visitor类的方法    
    void acceptVisitor(Visitor visitor);
}

class MyClass implements OriginalInterface {
    //Here "myInt" is final.So, once initialized, it should not be changed.
    private final int myInt;

    public MyClass() {
        myInt = 5;//Initial or default value
    }

    public int getMyInt() {
        return myInt;
    }

    // 实现acceptVisitor方法，
    @Override
    public void acceptVisitor(Visitor visitor) {
        visitor.visit(this);
    }
}

// 定义访客的接口
interface Visitor {
    //The method to visit MyClass
    void visit(MyClass myClassObject);
}

// 实现对应的接口，完成visit    
class ConcreteVisitor implements Visitor {
    @Override
    public void visit(MyClass myClassObject) {
        System.out.println("Current value of myInt=" + myClassObject. getMyInt());
        System.out.println("Visitor will make it double and display it.");
        System.out.println("Current value of myInt=" + 2 * myClassObject. getMyInt());
        System.out.println("Exiting from Visitor.");
    }
}

class VisitorPatternExample {
    public static void main(String[] args) {
        System.out.println("***Visitor Pattern Demo***\n");
        Visitor visitor = new ConcreteVisitor();
        MyClass myClass = new MyClass();
        myClass.acceptVisitor(visitor);
    }
}
```

## 补充 
### 1.什么时候应该考虑实现访问者设计模式    
您需要在不更改其相应类的情况下向一组对象添加新操作。实现访问者模式是主要目标之一。当操作经常变化时，这种方法可以成为您的救星。在这种模式中，封装不是主要关注点。如果需要改变各种操作的逻辑，可以通过visitor实现来简单的实现 

### 2.这种模式有什么缺点吗？    
1.封装不是它的主要关注点。所以，你可以通过使用访问者来打破封装的力量    
Encapsulation is not its key concern. So, you can break the power  of encapsulation by using visitors   

2.如果您需要频繁地向现有架构添加新的具体类，访问者层次结构将变得难以维护。例如，假设您现在想在原始层次结构中添加另一个具体类。那么在这种情况下，您需要相应地修改访问者类层次结构以实现目的。    
If you need to frequently add new concrete classes to an existing  architecture, the visitor hierarchy becomes difficult to maintain.  For example, suppose you want to add another concrete class in  the original hierarchy now. Then in this case, you need to modify  visitor class hierarchy accordingly to fulfill the purpose.

### 3.假设我需要在现有架构中支持新操作。我应该如何处理访问者模式    
对于每个新操作，创建一个新的访问者子类并在其中实现操作。然后，按照前面示例中显示的方式访问现有结构。    

### 菜鸟教程补充    
意图：主要将数据结构与数据操作分离。

主要解决：稳定的数据结构和易变的操作耦合问题。

何时使用：需要对一个对象结构中的对象进行很多不同的并且不相关的操作，而需要避免让这些操作"污染"这些对象的类，使用访问者模式将这些封装到类中。    

优点： 
1、符合单一职责原则。   
2、优秀的扩展性。   
3、灵活性。 

缺点： 
1、具体元素对访问者公布细节，违反了迪米特原则。     
2、具体元素变更比较困难。   
3、违反了依赖倒置原则，依赖了具体类，没有依赖抽象。     

### 菜鸟教程实现    
![image.png](https://s2.loli.net/2022/11/15/UkKBWjtCb1co7FA.png)    
```java
// 定义一个表示元素的接口   

public interface ComputerPart {
   public void accept(ComputerPartVisitor computerPartVisitor);
   // 每个实现该接口的类都会有一个accept方法，接收对应的Visitor   
   // 换言之，我们会有一个Visitor方法，维护所有实现“ComputerPart”的类的 visit方法
   // 这也是我们说“随着架构中的具体类增多，维护更加麻烦”的原因 
}

// 创建扩展了上述类的实体类。   
public class Keyboard  implements ComputerPart {
 
   @Override
   public void accept(ComputerPartVisitor computerPartVisitor) {
      computerPartVisitor.visit(this);
   }
}

public class Monitor  implements ComputerPart {
 
   @Override
   public void accept(ComputerPartVisitor computerPartVisitor) {
      computerPartVisitor.visit(this);
   }
}

public class Mouse  implements ComputerPart {
 
   @Override
   public void accept(ComputerPartVisitor computerPartVisitor) {
      computerPartVisitor.visit(this);
   }
}


public class Computer implements ComputerPart {
   
   ComputerPart[] parts;
 
   public Computer(){
      parts = new ComputerPart[] {new Mouse(), new Keyboard(), new Monitor()};      
   } 
 
 
   @Override
   public void accept(ComputerPartVisitor computerPartVisitor) {
      for (int i = 0; i < parts.length; i++) {
         parts[i].accept(computerPartVisitor);
      }
      computerPartVisitor.visit(this);
   }
}

// 定义一个表示访问者的接口     
public interface ComputerPartVisitor {
   // ComputerPartVisitor 对于之前提到的具体类(Computer Mouse keyBoard Monitor)
   public void visit(Computer computer);
   public void visit(Mouse mouse);
   public void visit(Keyboard keyboard);
   public void visit(Monitor monitor);
}

// 创建实现了上述类的实体访问者,即实现访问者接口   
public class ComputerPartDisplayVisitor implements ComputerPartVisitor {
   // 对每个具体类的Visit方法做出操作  
   @Override
   public void visit(Computer computer) {
      System.out.println("Displaying Computer.");
   }
 
   @Override
   public void visit(Mouse mouse) {
      System.out.println("Displaying Mouse.");
   }
 
   @Override
   public void visit(Keyboard keyboard) {
      System.out.println("Displaying Keyboard.");
   }
 
   @Override
   public void visit(Monitor monitor) {
      System.out.println("Displaying Monitor.");
   }
}

// 测试，使用 ComputerPartDisplayVisitor 来显示 Computer 的组成部分。   

public class VisitorPatternDemo {
   public static void main(String[] args) {
 
      ComputerPart computer = new Computer();
      computer.accept(new ComputerPartDisplayVisitor());
   }
}
```