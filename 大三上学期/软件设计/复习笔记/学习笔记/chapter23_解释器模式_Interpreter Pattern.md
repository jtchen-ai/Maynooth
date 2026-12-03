# Chapter23  
## PPT概述  

### Gof定义与概念   
给定一种语言，定义其语法的表示以及使用该表示来解释该语言中的句子的解释器。  
Given a language, define a representation for its grammar along with an interpreter that uses the representation to interpret sentences in the language.    

> 使用场景： 1、可以将一个需要解释执行的语言中的句子表示为一个抽象语法树。 2、一些重复出现的问题可以用一种简单的语言来进行表达。 3、一个简单语法需要解释的场景。(此部分来自菜鸟教程)    


要理解这种模式，您需要熟悉一些关键术语，例如句子、语法、语言等。因此，如果您不熟悉 Automata 中的形式语言主题，您可能需要访问它们    
To understand this pattern, you need to be familiar with some key terms, like sentences, grammar, languages, and so forth. So, you may need to visit the topics of formal languages in Automata, if you are not familiar with them  

通常，此模式处理如何评估语言中的句子。因此，您首先需要定义一个语法来表示该语言。然后解释器处理该语法。如果语法简单，这种模式是最好的。  
Normally, this pattern deals with how to evaluate sentences in a language. So, you first need to define a grammar to represent the language. Then the interpreter deals with that grammar. This pattern is best if the grammar is simple.   

该模式中的每个类都可以代表该语言的一个规则，并且它应该有一个方法来解释一个表达式。因此，要处理更多的规则，您需要创建更多的类。这就是为什么不应使用解释器模式来处理复杂语法的原因。  
Each class in this pattern may represent a rule in that language, and it should have a method to interpret an expression. So, to handle a greater number of rules, you need to create a greater number of classes. This is why an interpreter pattern should not be used to handle complex grammar. 

让我们考虑计算器程序中的不同算术表达式。尽管这些表达式不同，但它们都是使用一些基本规则构造的，这些规则在（这些算术表达式的）语言语法中定义。因此，最好是您可以解释这些规则的通用组合，而不是将每个规则组合视为单独的案例。在这种情况下可以使用解释器模式    
Let’s consider different arithmetic expressions in a calculator program. Though these expressions are different, they are all constructed using some basic rules, which are defined in the grammar of the language (of these arithmetic expressions). So, it is best if you can interpret a generic combination of these rules rather than treat each combination of rules as separate cases. An interpreter pattern can be used in such a scenario.    

这种模式的典型结构通常用类似于图 23-1 的图来描述。  
![image.png](https://s2.loli.net/2022/12/11/FlMTZu1fvwsBAWJ.png)    
AbstractExpression：通常是一个带有解释方法的接口。您需要将上下文对象传递给此方法。  

TerminalExpression：用于终端表达式。终端表达式不需要其他表达式来解释。这些基本上是数据结构中的叶节点（即，它们没有子节点）。    

NonterminalExpression：用于非终端表达式。也称为 AlternationExpression、RepititionExpression 或 SequenceExpression。这些就像可以同时包含终结符和非终结符表达式的组合。当您对此调用 interpret() 方法时，您基本上是在其所有子项上调用它。  

Context：包含解释器需要的全局信息。    

Client：调用 interpret() 方法。它可以根据语言规则选择性地构建语法树。   

### 实例    
翻译外语的翻译。    
Java编译器将Java源代码解释为JVM可以理解的字节码。   

### 类图介绍    
// 其它描述过多，需要的话看书
![image.png](https://s2.loli.net/2022/12/11/F4LsThHukEBdrXV.png)    

![image.png](https://s2.loli.net/2022/12/11/eQzybVjFCNRtEUw.png)    
## 书籍示例和介绍   
这部分写了菜鸟教程的实现，建议先看  
### 书本Java实现    
```java 
// 在这里的规则设定和菜鸟教程的实现的实现是类似的   
// 默认你先读了后面"菜鸟教程的实现"的内容
import java.util.ArrayList;
import java.util.List;

// 定义"Employee"，它会根据Context而给出判断    
interface IEmployee {
    public boolean interpret(Context context);
}

public class IndividualEmployee implements IEmployee {
    private int yearOfExperience;
    private String currentGrade;

    public IndividualEmployee(int experience, String grade) {
        this.yearOfExperience = experience;
        this.currentGrade = grade;
    }

    // IndividualEmployee 的判断基于"yearOfExperience"和"context.getYearofExperience"
    // 以及context.getPermissibleGrades() 的关系    
    // 在这里就定义好了IndividualEmployee的interpret的规则
    @Override
    public boolean interpret(Context context) {
        if (this.yearOfExperience >= context.getYearofExperience() && context.
                getPermissibleGrades().contains(this.currentGrade)) {
            return true;
        }
        return false;
    }
}

// 下面的OR AND Not 同理    ==============================================
class OrExpression implements IEmployee {
    private IEmployee emp1;
    private IEmployee emp2;

    public OrExpression(IEmployee emp1, IEmployee emp2) {
        this.emp1 = emp1;
        this.emp2 = emp2;
    }

    @Override
    public boolean interpret(Context context) {
        return emp1.interpret(context) || emp2.interpret(context);
    }
}

class AndExpression implements IEmployee {
    private IEmployee emp1;
    private IEmployee emp2;

    public AndExpression(IEmployee emp1, IEmployee emp2) {
        this.emp1 = emp1;
        this.emp2 = emp2;
    }

    @Override
    public boolean interpret(Context context) {
        return emp1.interpret(context) && emp2.interpret(context);
    }
}

class NotExpression implements IEmployee {
    private IEmployee emp;

    public NotExpression(IEmployee expr) {
        this.emp = expr;
    }

    @Override
    public boolean interpret(Context context) {
        return !emp.interpret(context);
    }
}
// =======================================================================

// Context是这个例子中用来辅助规则判断的部分    
class Context {
    private int yearofExperience;
    private List<String> permissibleGrades;

    public Context(int experience, String... allowedGrades) {
        this.yearofExperience = experience;
        this.permissibleGrades = new ArrayList<>();
        for (String grade : allowedGrades) {
            permissibleGrades.add(grade);
        }
    }

    public int getYearofExperience() {
        return yearofExperience;
    }

    public List<String> getPermissibleGrades() {
        return permissibleGrades;
    }
}

// EmployeeBuilder也是用于辅助的部分，其将两个IEmployee和"operator"对应
// 这里的"operator"其实就是上面对应的三个实现了IEmployee的Expression    
class EmployeeBuilder {
    public IEmployee buildExpression(IEmployee emp1, String operator,
                                     IEmployee emp2) {
//Whatever the input,converting it to lowarcase
        switch (operator.toLowerCase()) {
            case "or":
                return new OrExpression(emp1, emp2);
            case "and":
                return new AndExpression(emp1, emp2);
            case "not":
                return new NotExpression(emp1);
            default:
                System.out.println("Only AND,OR and NOT operators are allowed at present");
                return null;
        }
    }
}

class InterpreterPatternExample {
    public static void main(String[] args) {
        System.out.println("***Interpreter Pattern Demo***\n");
//Minimum Criteria for promoton is:
//The year of experience is minimum 10 yrs. and
//Employee grade should be either G2 or G3
        Context context = new Context(10, "G2", "G3");
//Different employees with grades
        IEmployee emp1 = new IndividualEmployee(5, "G1");
        IEmployee emp2 = new IndividualEmployee(10, "G2");
        IEmployee emp3 = new IndividualEmployee(15, "G3");
        IEmployee emp4 = new IndividualEmployee(20, "G4");
        EmployeeBuilder builder = new EmployeeBuilder();
        System.out.println("emp1 is eligible for promotion. " + emp1.interpret(context));
        System.out.println("emp2 is eligible for promotion. " + emp2.interpret(context));
        System.out.println("emp3 is eligible for promotion. " + emp3.interpret(context));
        System.out.println("emp4 is eligible for promotion. " + emp4.interpret(context));
        System.out.println("Is either emp1 or emp3 is eligible for promotion?" + builder.buildExpression(emp1, "Or", emp3).interpret(context));
        System.out.println("Is both emp2 and emp4 are eligible for promotion? ?" + builder.buildExpression(emp2, "And", emp4).interpret(context));
        System.out.println("The statement 'emp3 is NOT eligible for promotion' is true? " + builder.buildExpression(emp3, "Not", null).interpret(context));
//Invalid input expression
//System.out.println("Is either emp1 or emp3 is eligible forpromotion?" +builder.buildExpression(emp1,"Wrong",emp3). interpret(context));
    }
}
```

### 菜鸟教程实现    
我们将创建一个接口 Expression 和实现了 Expression 接口的实体类。定义作为上下文中主要解释器的 TerminalExpression 类。其他的类 OrExpression、AndExpression 用于创建组合式表达式。

InterpreterPatternDemo，我们的演示类使用 Expression 类创建规则和演示表达式的解析。

![image.png](https://s2.loli.net/2022/12/17/1XJFvNj3tgQq48I.png)    

```java
// 创建一个表达式接口   
public interface Expression {
    // 解释器
   public boolean interpret(String context);
}

// 创建实现了上述接口的实体类。
// 判断终结符
class TerminalExpression implements Expression {
   
    private String data;

    // 设定相关的data数据(判断目标)   
    public TerminalExpression(String data){
        this.data = data; 
    }

    // 实现解释的函数   
    @Override
    public boolean interpret(String context) {
        if(context.contains(data)){
            return true;
        }
        return false;
    }
}

// 判断or语句
public class OrExpression implements Expression {
    
    private Expression expr1 = null;
    private Expression expr2 = null;

    // 构造时指定对应的两个式子
    public OrExpression(Expression expr1, Expression expr2) { 
        this.expr1 = expr1;
        this.expr2 = expr2;
    }

    // return传入context的Or结果    
    @Override
    public boolean interpret(String context) {      
        return expr1.interpret(context) || expr2.interpret(context);
    }
}

class AndExpression implements Expression {
    
   private Expression expr1 = null;
   private Expression expr2 = null;
 
   public AndExpression(Expression expr1, Expression expr2) { 
      this.expr1 = expr1;
      this.expr2 = expr2;
   }
 
   @Override
   public boolean interpret(String context) {      
      return expr1.interpret(context) && expr2.interpret(context);
   }
}

// =============

//测试部分  

class InterpreterPatternDemo {

    // 设定相关规则
    //规则：Robert 和 John 是男性
    public static Expression getMaleExpression(){
        Expression robert = new TerminalExpression("Robert");
        Expression john = new TerminalExpression("John");
        return new OrExpression(robert, john);    
    }

    //规则：Julie 是一个已婚的女性
    public static Expression getMarriedWomanExpression(){
        Expression julie = new TerminalExpression("Julie");
        Expression married = new TerminalExpression("Married");
        return new AndExpression(julie, married);    
    }

    public static void main(String[] args) {
        // 新建一个isMale的exp，利用上面的getMaleExpression方法 
        // 实际上就是用getMaleExpression解释的isMale的判断规则
        Expression isMale = getMaleExpression();
        Expression isMarriedWoman = getMarriedWomanExpression();

        // 让isMale来解释"John"，根据规则，返回true
        System.out.println("John is male? " + isMale.interpret("John"));
        System.out.println("Julie is a married women? " 
        + isMarriedWoman.interpret("Married Julie"));
    }
}

```

## 补充 
### 1.我什么时候应该使用这个模式？  
在日常编程中，用处不大。尽管在极少数情况下，您可能需要使用自己的编程语言来定义特定协议。在这种情况下，这种模式可能会派上用场。但在继续之前，您必须问问自己投资回报率 (ROI)。    

In daily programming, it is not needed very much. Though in some rare situations, you may need to work with your own programming language to define specific protocols. In a situation like this, this pattern may become handy. But before you proceed, you must ask yourself about the return on investment (ROI).

### 2.使用解释器设计模式的优点是什么？  
• 你在很大程度上参与了如何为你的语言定义语法以及如何表示和解释这些句子的过程。您也可以更改和扩展语法。 
You are very much involved in the process of how to define grammar for your language and how to represent and interpret those sentences. You can change and extend your grammar also.

• 您对如何解释这些表述(expressions)有充分的自由。    
You have full freedom over how to interpret these expressions.  

### 3.与使用解释器设计模式相关的挑战是什么？    
我认为工作量是最大的问题。维护复杂的语法也变得棘手，因为您可能需要创建（和维护）单独的类来处理不同的规则。  
I believe that the amount of work is the biggest concern. Also maintaining complex grammar becomes tricky because you may need to create (and maintain) separate classes to deal with different rules.  

### 菜鸟教程补充    
意图：给定一个语言，定义它的文法表示，并定义一个解释器，这个解释器使用该标识来解释语言中的句子。

主要解决：对于一些固定文法构建一个解释句子的解释器。

何时使用：如果一种特定类型的问题发生的频率足够高，那么可能就值得将该问题的各个实例表述为一个简单语言中的句子。这样就可以构建一个解释器，该解释器通过解释这些句子来解决该问题。

如何解决：构建语法树，定义终结符与非终结符。

使用场景： 1、可以将一个需要解释执行的语言中的句子表示为一个抽象语法树。 2、一些重复出现的问题可以用一种简单的语言来进行表达。 3、一个简单语法需要解释的场景。

注意事项：可利用场景比较少，JAVA 中如果碰到可以用 expression4J 代替。

优点：  
1、可扩展性比较好，灵活。   
2、增加了新的解释表达式的方式。     
3、易于实现简单文法。   

缺点：  
1、可利用场景比较少。   
2、对于复杂的文法比较难维护。   
3、解释器模式会引起类膨胀。     
4、解释器模式采用递归调用方法   