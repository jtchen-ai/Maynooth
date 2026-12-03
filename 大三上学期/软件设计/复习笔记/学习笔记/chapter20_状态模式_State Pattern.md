# Chapter20  
## PPT概述  

### Gof定义与概念   
允许一个对象在其内部状态改变时改变其行为。该对象将出现改变其类别    
Allow an object to alter its behavior when its internal state changes. The object will appear to change its class.  

假设您正在处理代码库快速增长的大型应用程序。结果，情况变得复杂，您可能需要引入大量 if-else 块/switch 语句来保护各种条件。状态模式适合这种情况。它允许您的对象根据当前状态做出不同的行为，并且您可以使用不同的类定义特定于状态的行为。   
Suppose that you are dealing with a large-scale application where the codebase is rapidly growing. As a result, the situation becomes complex and you may need to introduce lots of if-else blocks/switch statements to guard the various conditions. The state pattern fits in such a context. It allows your objects to behave differently based on the current state, and you can define state-specific behaviors with different classes.  

因此，在这种模式中，您开始考虑应用程序的可能状态，并相应地隔离代码。理想情况下，每个状态都独立于其他状态。您跟踪这些状态，并且您的代码根据当前状态的行为做出响应。例如，假设您正在观看电视 (TV) 节目/节目。如果您按下电视遥控器上的静音按钮，您会注意到电视的状态发生了变化。但是如果电视已经关闭，您将不会注意到任何变化。     
So, in this pattern, you start thinking in terms of possible states of your application,and you segregate the code accordingly. Ideally, each of the states is independent of other states. You keep track of these states, and your code responds as per the behavior of the current state. For example, suppose that you are watching a television (TV) program/show. If you press the mute button on the TV’s remote control, you notice a state change in your TV. But you cannot notice any change if the TV is already turned off.    

因此，基本思想是，如果您的代码可以跟踪应用程序的当前状态，您就可以集中任务、隔离代码并做出相应的响应    
So, the basic idea is that if your code can track the current state of the application,you can centralize the task, segregate your code, and respond accordingly.  

### 例子    
考虑网络连接的场景——一个 TCP 连接。一个对象可以处于多种状态；例如，连接可能已经建立，连接可能已关闭，或者对象已经开始通过连接侦听。当此连接收到来自其他对象的请求时，它会根据其当前状态进行响应。   

交通信号灯或电视 (TV) 的功能也可以考虑在此类别中。例如，如果电视已处于开机模式，您可以更改频道。如果它处于关闭模式，它将不会响应频道更改请求。  

### 类图介绍    
以下实现模拟了电视及其遥控器的功能。假设您有一个遥控器来支持电视的操作。您可以简单地假设在任何给定时间，电视处于以下三种状态之一：开、关或静音。最初，电视处于关闭状态。当您按下遥控器上的开机按钮时，电视进入开机状态。如果您按下静音按钮，它会进入静音状态。  

![image.png](https://s2.loli.net/2022/12/09/SHhmyWIYZbwUpOf.png)    

以下实现的主要特点如下。    
-对于一个特定状态的行为，你有单独的类。例如，这里你有开、关、静音等类。 
-TV class是这里的主类（main这个词并不意味着它包括main()方法），客户端代码只与它对话。在设计模式方面，TV是这里的上下文类。
-在TV类中定义的操作是将行为委托给当前状态的对象实现。
-PossibleState是一个接口，定义了当你拥有一个对象时被调用的方法/操作。开、关和静音是实现这个接口的具体状态。 
-状态是自己触发状态转换的（一个状态到另一个状态）。

![image.png](https://s2.loli.net/2022/12/09/SDE5WPA9GViBapF.png)    

![image.png](https://s2.loli.net/2022/12/09/yXSDNV3OW1CElHw.png)    

## 书籍示例和介绍   
```java
// PossibleState 状态，定义了每个状态可能会有的操作 
// 对于这个遥控，我们设置的开、关、静音状态     
interface PossibleState {
    void pressOnButton(TV context);

    void pressOffButton(TV context);

    void pressMuteButton(TV context);
}

// 在下面定义了一系列的State类，共三个
// 可以先看TV类(对应这个实现的context)    
// =================================================================================

//Off state
class Off implements PossibleState {
    //User is pressing Off button when the TV is in Off state
    @Override
    public void pressOnButton(TV context) {
        //开电视
        System.out.println("You pressed On button. Going from Off to On state.");
        context.setCurrentState(new On());
        System.out.println(context.getCurrentState().toString());
    }

    //TV is Off already, user is pressing Off button again
    @Override
    public void pressOffButton(TV context) {
        // 关电视（但是此时已经是关闭状态了）
        System.out.println("You pressed Off button. TV is already in Off state.");
    }

    //User is pressing Mute button when the TV is in Off state
    @Override
    public void pressMuteButton(TV context) {
        // 静音模式 
        System.out.println("You pressed Mute button.TV is already in Off state, so Mute operation will not work.");
    }

    public String toString() {
        // 利用toString来获得状态   
        return "\t**TV is switched off now.**";
    }
}

// On状态同理————不过这会进行切换的是Off状态    
//On state
class On implements PossibleState {
    //TV is On already, user is pressing On button again
    @Override
    public void pressOnButton(TV context) {
        System.out.println("You pressed On button. TV is already in On state.");
    }

    //User is pressing Off button when the TV is in On state
    @Override
    public void pressOffButton(TV context) {
        System.out.println("You pressed Off button.Going from On to Off state.");
        context.setCurrentState(new Off());
        System.out.println(context.getCurrentState().toString());
    }

    //User is pressing Mute button when the TV is in On state
    @Override
    public void pressMuteButton(TV context) {
        System.out.println("You pressed Mute button.Going from On to Mute mode.");
        context.setCurrentState(new Mute());
        System.out.println(context.getCurrentState().toString());
    }

    public String toString() {
        return "\t**TV is switched on now.**";
    }
}

// Mute State可以转换到On状态和Off状态
//Mute state
class Mute implements PossibleState {
    //User is pressing On button when the TV is in Mute mode
    @Override
    public void pressOnButton(TV context) {
        System.out.println("You pressed On button.Going from Mute mode to On state.");
        context.setCurrentState(new On());
        System.out.println(context.getCurrentState().toString());
    }

    //User is pressing Off button when the TV is in Mute mode
    @Override
    public void pressOffButton(TV context) {
        System.out.println("You pressed Off button. Going from Mute mode to Off state.");
        context.setCurrentState(new Off());
        System.out.println(context.getCurrentState().toString());
    }

    //TV is in mute mode already, user is pressing mute button again
    @Override
    public void pressMuteButton(TV context) {
        System.out.println("You pressed Mute button.TV is already in Mute mode.");
    }

    public String toString() {
        return "\t**TV is silent(mute) now**";
    }
}

// =================================================================================

class TV {
    // 内部存储状态的变量   
    private PossibleState currentState;

    public TV() {
//Initially TV is initialized with Off state
        this.setCurrentState(new Off());
        // TV最开始的时候处于Off状态    
    }

    public PossibleState getCurrentState() {
        // 返回目前的状态   
        return currentState;
    }

    public void setCurrentState(PossibleState currentState) {
        // 设置状态，传入一个相关的PossibleState类  
        this.currentState = currentState;
    }

    // 对应的操控操作，实际上是调用了currentState内的各个方法   
    public void pressOffButton() {
        currentState.pressOffButton(this);//Delegating the state
    }

    public void pressOnButton() {
        currentState.pressOnButton(this);//Delegating the state
    }

    public void pressMuteButton() {
        currentState.pressMuteButton(this);//Delegating the state
    }
}

//Client
class StatePatternExample {
    public static void main(String[] args) {
        System.out.println("***State Pattern Demo***\n");
//Initially TV is Off.
        TV tv = new TV();
        System.out.println("User is pressing buttons in the following sequence:");
        System.out.println("Off->Mute->On->On->Mute->Mute->Off\n");
//TV is already in Off state.Again Off button is pressed.
        tv.pressOffButton();
//TV is already in Off state.Again Mute button is pressed.
        tv.pressMuteButton();
//Making the TV on
        tv.pressOnButton();
//TV is already in On state.Again On button is pressed.
        tv.pressOnButton();
//Putting the TV in Mute mode
        tv.pressMuteButton();
//TV is already in Mute mode.Again Mute button is pressed.
        tv.pressMuteButton();
//Making the TV off
        tv.pressOffButton();
    }
}
```

## 补充 
### 1.您如何在我们的实施中支持开闭原则？    
这些 TV 状态中的每一个都关闭以进行修改，但您可以向 TV 类添加全新的状态。    

### 2.策略模式和状态模式的共同特点是什么？  
两者都可以促进组合和委托    
Both can promote composition and delegation 

### 3.在我看来，这些状态对象的行为就像单例一样。这个对吗？  
是的。大多数时候他们都是这样做的。  

### 4.你能避免在方法参数中使用 "contexts "吗？    

如果您不想像这样使用上下文参数，您可能需要修改实现。为了快速概览，我只展示了修改后的 Package Explorer 视图和修改后的实现。  
If you do not want to use the context parameter like this, you may
need to modify the implementation. To give a quick overview,
I am presenting the modified Package Explorer view with a
modified implementation only.

在类 TV 中可以看到以下实现中的关键变化之一。 TV() 构造函数使用所有可能的状态对象进行初始化，这些对象用于后续阶段的状态更改。为此调用 getter 方法。考虑以下实现。    
One of the key changes in the following implementation can be seen in the class TV. The TV() constructor is initialized with all possible state objects, which are used for the change of states in later phases. The getter methods are invoked for this purpose. Consider the following implementation.   

### 5.状态设计模式的优点和缺点是什么？  
#### 状态模式的优点 
1.您已经看到，遵循打开/关闭原则，您可以轻松添加新状态和新行为。此外，可以毫不费力地扩展状态行为。例如，在此实现中，您可以在不更改电视类本身的情况下为电视类添加新状态和新行为。 
You have already seen that following the open/close principle, you can easily add new states and new behaviors. Also, a state behavior can be extended without hassle. For example, in this implementation, you can add a new state and a new behavior for a TV class without changing the TV class itself. 

2.减少了if-else语句的使用   
Reduces the use of if-else statements   

#### 状态模式的缺点 
状态模式也称为状态对象。所以，你可以假设更多的状态需要更多的代码，而明显的副作用是你很难维护    
The state pattern is also known as objects for states. So, you can assume that more states need more codes, and the obvious side effect is difficult maintenance for you    

### 菜鸟教程补充    
优点： 
1、封装了转换规则。     
2、枚举可能的状态，在枚举状态之前需要确定状态种类。     
3、将所有与某个状态有关的行为放到一个类中，并且可以方便地增加新的状态，只需要改变对象状态即可改变对象的行为。   
4、允许状态转换逻辑与状态对象合成一体，而不是某一个巨大的条件语句块。   
5、可以让多个环境对象共享一个状态对象，从而减少系统中对象的个数。   

缺点： 
1、状态模式的使用必然会增加系统类和对象的个数。     
2、状态模式的结构与实现都较为复杂，如果使用不当将导致程序结构和代码的混乱。     
3、状态模式对"开闭原则"的支持并不太好，对于可以切换状态的状态模式，增加新的状态类需要修改那些负责状态转换的源代码，否则无法切换到新增状态，而且修改某个状态类的行为也需修改对应类的源代码。 

使用场景： 1、行为随状态改变而改变的场景。 2、条件、分支语句的代替者。

应用实例： 1、打篮球的时候运动员可以有正常状态、不正常状态和超常状态。 2、曾侯乙编钟中，'钟是抽象接口','钟A'等是具体状态，'曾侯乙编钟'是具体环境（Context） 