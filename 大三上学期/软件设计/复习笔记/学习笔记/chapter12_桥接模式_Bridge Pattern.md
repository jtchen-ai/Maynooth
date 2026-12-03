# Chapter12  
## PPT概述  

### Gof定义与概念   
将抽象与其实现分离，以便两者可以独立地变化  
Decouple an abstraction from its implementation so that the two canvaryindependently    

• 您将实现与其抽象分离并为它们构建单独的继承结构。最后，您通过一座桥将它们连接起来。     
• 抽象和实现可以通过接口或抽象类来表示，但抽象包含对其实现者的引用。    
• 这个桥接接口使具体类的功能独立于接口实现类。您可以在结构上更改不同类型的类，而不会相互影响    

•You separate an implementation from its abstraction and build separate inheritance structures for them. Finally, you connect them through a bridge.    
•The abstraction and the implementation can be represented either through an interface or an abstract class, but the abstraction contains a reference.to its implementer.   
•This bridge interface makes the functionality of concrete classes independent from the interface implementer classes. You can alter different kinds of classes structurally without affecting each other   

### 例子    
GUI框架可以使用桥接模式，将抽象与平台的具体实现分开。例如，使用这种模式，它可以将一个窗口抽象与Linux和MacOS的窗口实现分开。 

在 Java 中，您可能会注意到 JDBC 的使用，它在您的应用程序和特定数据库之间提供了一座桥梁。例如，java.sql。 DriverManager 类和 java.sql.Driver 接口可以形成一个桥接模式，第一个扮演抽象的角色，第二个扮演实现者的角色。具体的实现者是 com.mysql.jdbc.Driver 或 oracle。 jdbc.driver.OracleDriver 等等。    

### 简易概况    
让我们从最常见的桥接模式类图开始（见图12-3）    
![image.png](https://s2.loli.net/2022/11/07/d7wpPEI3lfKonL5.png)    

Abstraction（一个抽象类）定义了抽象接口，它维护着Implementor的引用      
RefinedAbstraction（一个具体类）扩展了Abstraction所定义的接口    
Implementor（一个接口）定义了实现类的接口    
ConcreteImplementor（具体类）实现了 Implementor 接口    

### 类图介绍    
假设你是一个遥控器制造商，你需要为不同的电子产品制作遥控器。为简单起见，我们假设您目前接到订单，为电视和 DVD 播放器制造遥控器。我们还假设您的遥控器有两个主要功能：开和关。
![image.png](https://s2.loli.net/2022/11/07/6v3pgqUybundHMG.png)    

![image.png](https://s2.loli.net/2022/11/07/tHcfSJTmEQPAkbg.png)    

以下是以下实现的关键特征    
ElectronicGoods 抽象类起到抽象的作用； State 接口扮演实现者的角色。 

具体实现者是 OnState 类和 OffState 类。他们根据自己的要求实现了 moveState() 和 hardPressed() 接口方法   

ElectronicGoods抽象类持有一个State实现器的引用  

抽象方法将实现委托给实现者对象。例如，请注意 hardButtonPressed() 实际上是 state.hardPressed() 的简写，其中 state 是实现者对象   

有两个精炼的抽象概念。Television和DVD。该类对它从父类那里继承的方法很满意。但是DVD类想提供一个额外的功能，所以它实现了一个DVD专用的方法：doublePress()。doublePress()方法只在超类的抽象方面进行编码。

## 书籍示例和介绍   
### Java实现    
```java
//Implementor 要被实现的接口
interface State {
    void moveState();
    void hardPressed();
}

//A Concrete Implementor. 关键的实现者（On的状态）
class OnState implements State {
    @Override
    public void moveState() {
        System.out.print("On State\n");
    }

    @Override
    public void hardPressed() {
        System.out.print("\tThe device is already On.Do not press the button so hard.\n");
    }
}

//Another Concrete Implementor. 关键的实现者（Off的状态）
class OffState implements State {
    @Override
    public void moveState() {
        System.out.print("Off State\n");
    }

    @Override
    public void hardPressed() {
        System.out.print("\tThe device is Offline now.Do not press the off button again.\n");
    }
}

//Abstraction 一个描述电子物品的抽象类
abstract class ElectronicGoods {
    //Composition - implementor
    protected State state;
    // 记录一个关于implementor的引用（也就是State状态 ）


    /*
        也可以在ElectronicGoods的构造方法中，直接制定好State
        public ElectronicGoods(State state){
            this.state = state;
        }
    */

    // 相应的get和set方法=======================
    public State getState() {
        return state;
    }

    public void setState(State state) {
        this.state = state;
    }
    // 相应的get和set方法=======================

    /*
        Implementation specific:
        We are delegating the implementation to the Implementor object.
        我们将实现委托给 Implementor 对象。
    */

    // 或者说，我们在这里执行的方法，实际上是利用State的相关方法进行实现的
    public void moveToCurrentState() {
        System.out.print("The electronic item is functioning at : ");
        state.moveState();
    }

    public void hardButtonPressed() {
        state.hardPressed();
    }
}

//Refined Abstraction 细化的抽象类
//Television does not want to modify any superclass method.
// Television 类 先不做修改，作为对比
class Television extends ElectronicGoods {

}

/*DVD class also ok with the super class method.
In addition to this, it uses one additional method*/
// DVD类和父类相比，增加了新的方法
class DVD extends ElectronicGoods {
    /*
        Notice that following DVD specific method
        is coded with superclass methods but not with the implementor (State) method.S
        o, this approach will allow to  vary the abstraction and implementation independently.

        请注意，以下 DVD 特定方法是用超类方法编码的，而不是用实现者（State）方法编码的。
        因此，这种方法将允许独立地改变抽象和实现。
     */
    public void doublePress() {
        hardButtonPressed();
        hardButtonPressed();
    }
}

class BridgePatternDemo {
    public static void main(String[] args) {
        System.out.println("***Bridge Pattern Demo***");
        System.out.println("\n Dealing with a Television at present.");
        State presentState = new OnState();

        // 演示TV
        // 在On状态的转化
        ElectronicGoods eItem = new Television();
        eItem.setState(presentState);
        eItem.moveToCurrentState();

        //hard press
        // 按下按键，并且在Off状态转换
        eItem.hardButtonPressed();
        //Verifying Off state of the Television now
        presentState = new OffState();
        eItem.setState(presentState);
        eItem.moveToCurrentState();

        // DvD演示
        System.out.println("\n Dealing with a DVD now.");
        presentState = new OnState();
        eItem = new DVD();
        eItem.setState(presentState);
        eItem.moveToCurrentState();

        presentState = new OffState();
        eItem = new DVD();
        eItem.setState(presentState);
        eItem.moveToCurrentState();

        //hard press-A DVD specific method
        // DVD特殊的方法
        ((DVD)eItem).doublePress();
        // 这里前面的(DVD)设置了相关的强制转换

        /*The following line of code will cause error because a television
        object does not have this method. */
        // 而下面的方法会报错————因为Television并没有这个方法 
        //(new Television(presentState)).doublePress();
        }
    }
```

## 补充 
### 1.可以使用简单的子类，而不是这种设计。 这是否正确？ 
不会。通过简单的子类化，您的实现不能动态变化。看起来实现与子类化技术的行为不同，但实际上，这些变化在编译时已经绑定到抽象。  

### 2.使用桥接设计模式的主要优势是什么？    
• 实现不受抽象约束。    
• 抽象和实现都可以独立增长。   
• 具体类独立于接口实现类（即其中一个的更改不会影响另一个）。您还可以以不同的方式改变接口和具体实现。    

• The implementations are not bound to the abstractions.    
• Both the abstractions and the implementations can grow  independently.    
• Concrete classes are independent from the interface implementer  classes (i.e., changes in one of these does not affect the other).  You can also vary the interface and the concrete implementations  in different ways. 

### 3.与这种模式相关的挑战是什么?   
• 整体结构可能会变得复杂。 
• 有时会与适配器模式混淆。 （适配器模式的主要目的是只处理不兼容的接口。）   

• The overall structure may become complex.     
• Sometimes it is confused with the adapter pattern. (The key  purpose of an adapter pattern is to deal with incompatible  interfaces only.)    

### 菜鸟教程补充    
桥接（Bridge）是用于把抽象化与实现化解耦，使得二者可以独立变化。这种类型的设计模式属于结构型模式，它通过提供抽象化和实现化之间的桥接结构，来实现二者的解耦。

这种模式涉及到一个作为桥接的接口，使得实体类的功能独立于接口实现类。这两种类型的类可被结构化改变而互不影响。    

优点： 1、抽象和实现的分离。 2、优秀的扩展能力。 3、实现细节对客户透明。

缺点：桥接模式的引入会增加系统的理解与设计难度，由于聚合关联关系建立在抽象层，要求开发者针对抽象进行设计与编程。    

使用场景： 1、如果一个系统需要在构件的抽象化角色和具体化角色之间增加更多的灵活性，避免在两个层次之间建立静态的继承联系，通过桥接模式可以使它们在抽象层建立一个关联关系。 2、对于那些不希望使用继承或因为多层次继承导致系统类的个数急剧增加的系统，桥接模式尤为适用。 3、一个类存在两个独立变化的维度，且这两个维度都需要进行扩展。

注意事项：对于两个独立变化的维度，使用桥接模式再适合不过了。    