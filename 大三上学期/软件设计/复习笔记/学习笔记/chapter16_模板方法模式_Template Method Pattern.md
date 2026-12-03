# Chapter16  
## PPT概述  

### Gof定义与概念   
在一个操作中定义一个算法的骨架，将一些步骤推迟到子类。模板方法让子类在不改变算法结构的情况下重新定义算法的某些步骤  
Define the skeleton of an algorithm in an operation, deferring some steps to subclasses. Template method lets subclasses redefine certain steps of an algorithm without changing the algorithm’s structure  

在模板方法中，您定义算法的最小或基本结构。然后你将一些责任交给子类。关键意图是您可以重新定义算法的某些步骤，但这些更改不应影响算法的基本流程。  
因此，当您实现多步算法并且希望允许通过子类进行自定义时，此设计模式很有用。    
In a template method, you define the minimum or essential structure of an algorithm. Then you defer some responsibilities to the subclasses. The key intent is that you can redefine certain steps of an algorithm, but those changes should not impact the basic flow of the algorithm.    
So, this design pattern is useful when you implement a multistep algorithm and you want to allow customization through subclasses.  

### 示例    
假设您要从一家餐馆订购披萨。对于厨师来说，披萨的基本准备是一样的；他根据客户的选择添加了一些最终浇头。例如，您可以选择素食披萨或非素食披萨。您还可以选择培根、洋葱、额外的奶酪、蘑菇等配料。厨师根据您的喜好准备最终产品。

### 类图介绍    
> 在下面的实施中，我假设每个工科学生需要在最初的学期完成数学课程，然后完成软技能课程（该课程可能涉及沟通技巧、性格特征、人员管理技能等）以获得学位。稍后您将向这些课程（计算机科学或电子学）添加特殊论文。为此，在抽象类 BasicEngineering 中定义了方法 completeCourse()。我还将该方法标记为最终方法，这样 BasicEngineering 的子类就无法覆盖 completeCourse() 方法来改变课程完成顺序的顺序。另外两个具体类——ComputerScience 和 Electronics 是 BasicEngineering 类的子类，它们根据需要完成抽象方法 completeSpecialPaper()。   

![image.png](https://s2.loli.net/2022/11/28/saDbmK5NZr3khA2.png)    

![image.png](https://s2.loli.net/2022/11/28/6kfFExUrVGeHqOm.png)    

## 书籍示例和介绍   
### 书本实现    
```java
abstract class BasicEngineering
{
    //Making the method final to prevent overriding.
    public final void completeCourse() {
        //The course needs to be completed in the following sequence
        //1.Math-2.SoftSkills-3.Special Paper
        //Common Papers:
        completeMath();
        completeSoftSkills();
        //Specialization Paper:
        completeSpecialPaper();
    }

    // 定义了两个固定的动作 
    // 留下一个为abstract的方法供子类去详细地完成   

    private void completeMath()
    {
        System.out.println("1.Mathematics");
    }
    private void completeSoftSkills()
    {
        System.out.println("2.SoftSkills");
    }
    public abstract void completeSpecialPaper();
}
class ComputerScience extends BasicEngineering
{
    // ComputerScience 继承自BasicEngineering 并且对 "completeSpecialPaper" 方法做了相关的Override  
    @Override
    public void completeSpecialPaper() {
        System.out.println("3.Object-Oriented Programming");
    }
}
class Electronics extends BasicEngineering
{
    //Electronics同理, 继承自BasicEngineering 并且对 "completeSpecialPaper" 方法做了相关的Override

    @Override
    public void completeSpecialPaper()
    {
        System.out.println("3.Digital Logic and Circuit Theory");
    }
}
class TemplateMethodPatternExample {
    public static void main(String[] args) {
        System.out.println("***Template Method Pattern Demo***\n");
        BasicEngineering preferrredCourse = new ComputerScience();
        System.out.println("Computer Sc. course will be completed in following order:");
        preferrredCourse.completeCourse();
        System.out.println();
        preferrredCourse = new Electronics();
        System.out.println("Electronics course will be completed in following order:");
        preferrredCourse.completeCourse();
    }
}
```

## 补充 
### 1.看起来这个模式类似于Builder模式。理解正确吗？ 
不，你不应该忘记核心意图；Template Method是一种行为设计模式，而Builder是一种创建型设计模式。    
在构建器模式中，客户/顾客是老板——他们可以控制算法的顺序。另一方面，在模板方法模式中，你是老板——你把代码放在一个中心位置，你只提供相应的行为（例如，注意 BasicEngineering 中的 completeCourse() 方法，看看课程完成顺序是怎样的在那里定义）。 
因此，您可以绝对控制执行流程。您还可以根据需要更改您的模板，然后其他参与者需要跟随您    

### 2.使用模板设计模式的主要优点是什么  
• 您可以控制算法的流程。客户无法更改它们。 （注意completeCourse()在抽象类BasicEngineering中用final关键字标记）    
• 公共操作放在一个集中的位置，例如放在一个抽象类中。子类可以只重新定义变化的部分，这样就可以避免冗余代码。  

• You can control the flow of the algorithms. Clients cannot change them. (Notice that completeCourse() is marked with final keyword in the abstract class BasicEngineering)    
• Common operations are placed in a centralized location, for example, in an abstract class. The subclasses can redefine only the varying parts, so that, you can avoid redundant codes.    

### 3.与模板设计模式有关的关键挑战/缺点是什么？ 
• 客户端代码不能指导步骤的顺序（如果你需要这种方法，你可以遵循Builder模式）。   
• Client code cannot direct the sequence of steps (If you need that approach, you may follow the Builder pattern).    

• 子类可以覆盖父类中定义的方法（即隐藏父类中的原始定义），这可能违反 Liskov 替换原则，该原则基本上是这样说的：如果 S 是 T 的子类型，则类型 T 的对象可以替换为对象类型 S。   
• A subclass can override a method defined in the parent class (i.e. hiding the original definition in parent class) which can go against Liskov Substitution Principle that basically says: If S is a subtype of T, then objects of type T can be replaced with objects of type S.       

• 更多的子类意味着更分散的代码和更难的维护。    
• More subclass means more scattered codes and difficult maintenance.   

### 菜鸟教程补充    
优点： 1、封装不变部分，扩展可变部分。 2、提取公共代码，便于维护。 3、行为由父类控制，子类实现。    

缺点：每一个不同的实现都需要一个子类来实现，导致类的个数增加，使得系统更加庞大。    

使用场景： 1、有多个子类共有的方法，且逻辑相同。 2、重要的、复杂的方法，可以考虑作为模板方法。  

模版模式的特点：从头至尾，各个属性的位置都是固定的，是一个大而全的东西，固定了流程，按照模版来就行。各个抽象方法都是不重复的功能，有的渲染头部，有的选择底部

### 模板模式和策略模式的区别    
1.模板模式一般只针对一套算法，注重对同一个算法的不同细节进行抽象提供不同的实现。而策略模式注重多套算法多套实现  

2.模板模式是在固定的流程（选择什么方法，按什么顺序）的情况下，对相关的方法进行细分和优化（比如大学生三年级都是学习专业内容，但是每个专业都有自己特别的内容）    

3.对于策略模式而言，一个“策略”是一个 整体的(完整的) 算法，算法是可以被整体替换的。而模板方法只能被替换其中的特定点（特别的方法），算法流程是固定不可变的。  
