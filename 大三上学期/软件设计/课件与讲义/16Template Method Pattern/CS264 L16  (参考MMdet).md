# CS264 L16  (参考MMdet)



你好。作为资深学术研究者，我将基于你提供的课件《Chapter 16: Template Method Pattern》（模板方法模式），深入剖析该设计模式旨在解决的现实软件设计问题、应用场景、UML 架构及其背后的逻辑。

------

### 1. 核心问题的提出：解决代码冗余与流程控制

这个模式的核心是为了解决**算法骨架的复用**与**具体步骤的差异化**之间的矛盾。

#### 原文引用与翻译

> • Define the skeleton of an algorithm in an operation, deferring some steps to subclasses.
>
> Template method lets subclasses redefine certain steps of an algorithm without changing the algorithm's structure.

> 翻译：
>
> 在一个操作中定义算法的骨架，将一些步骤推迟到子类中实现。模板方法允许子类在不改变算法结构的情况下重新定义算法的某些步骤。

> • Remember that this pattern makes sense when you want to avoid duplicate codes in your application.

> 翻译：
>
> 请记住，当你希望避免应用程序中的重复代码时，使用此模式是有意义的。

#### 专业讲解：现实中的软件设计痛点

在软件开发中，我们经常遇到一种场景：**多个业务逻辑的整体流程（算法结构）是完全一致的，但在流程中的某几个特定环节（步骤）上存在差异。**

**如果不使用模板方法模式，会产生什么严重的“坏影响”？**

1. **代码重复（Code Duplication）**：
   - 假设有两个类 `ClassA` 和 `ClassB`，它们执行类似的任务。如果它们的流程中有 80% 的代码（通用步骤）是完全一样的，只有 20% 不同。不使用模式时，开发者往往会复制粘贴这 80% 的代码到两个类中。
   - **后果**：一旦通用逻辑需要修改（例如修复 Bug），你需要去每一个复制过的地方修改，极易遗漏，导致维护噩梦。
2. **流程控制松散（Loose Control of Flow）**：
   - 如果让子类完全自由发挥，它们可能会打乱步骤的执行顺序（例如，本该先“初始化”再“执行”，子类可能颠倒了顺序）。
   - **后果**：系统的稳定性下降，无法强制执行标准化的业务流程。

模板方法模式的解决方案：

它通过定义一个**“模板”**（即父类中的通用算法骨架），将不变的逻辑（那 80%）固定下来，只将变化的逻辑（那 20%）留给子类去实现。

------

### 2. 结合真实场景的深度解析

课件中通过“工程课程设计”的例子，非常直观地展示了该模式的应用。

#### 场景描述：工程类课程系统设计

> • Suppose that you are making a program to design engineering courses.
>
> Let's assume that the first semester is common for all streams.
>
> • In subsequent semesters, you need to add new papers/subjects to the application based on the course.

> 翻译：
>
> 假设你正在编写一个程序来设计工程课程。让我们假设第一学期对所有专业流都是通用的。在随后的学期中，你需要根据具体专业向应用程序添加新的试卷/科目。

#### 场景中的具体问题

- **通用部分**：无论是“计算机科学”专业还是“电子工程”专业，学生都需要完成数学课（Math）和软技能课（Soft Skills）。
- **差异部分**：专业课（Special Paper）是不同的。
- **开发挑战**：如果不使用模式，你需要在 `ComputerScience` 类和 `Electronics` 类中分别写一遍“完成数学”和“完成软技能”的代码。

#### 解决方案流程

使用模板方法模式，我们将“上课”这个大流程固定在父类中。

------

### 3. UML 图解与公式化流程分析

![image-20251205085709289](D:\Typora\img\image-20251205085709289.png)

这是理解该模式如何运作的关键部分。请参考课件第 8 页的类图。

#### UML 架构分析

> • Class Diagram
>
> BasicEngineering (Abstract Class)
>
> Electronics (Concrete Class)
>
> ComputerScience (Concrete Class)

**我们要讲清楚这个 UML 谁继承谁，谁实现谁，为什么这样实现能够解决问题：**

1. **抽象父类 (`BasicEngineering`)**：

   - **角色**：这是核心的“模板”。

   - **关键方法 1 (`completeCourse()`)**：这是**模板方法 (Template Method)**。

     - 它是**具体方法**（已有代码实现）。

     - **逻辑**：它定义了算法的步骤序列。

     - *代码逻辑推演*：`completeCourse()` 内部会依次调用 `completeMath()` -> `completeSoftSkills()` -> `completeSpecialPaper()`。

     - 

       **注意**：为了防止子类篡改流程，这个方法在 Java 中通常设计为 `final` 1。

       

       

   - **关键方法 2 (`completeMath`, `completeSoftSkills`)**：这是**具体操作 (Concrete Operations)**。

     - 因为所有专业都一样，所以在父类直接实现，供子类复用。

   - **关键方法 3 (`completeSpecialPaper`)**：这是**抽象操作 (Primitive/Abstract Operation)**。

     - 

       **标记**：在 UML 中通常用斜体或特定符号表示（如课件中的 $\emptyset^{a}$ 2）。

       

       

     - **逻辑**：父类不知道专业课具体是什么，所以留空（abstract），强制子类必须去实现它。

2. **具体子类 (`ComputerScience`, `Electronics`)**：

   - **关系**：继承自 `BasicEngineering`。
   - **职责**：它们**只需要**实现父类留下的那个抽象方法 `completeSpecialPaper()`。
   - **效果**：当调用 `ComputerScience` 的 `completeCourse()` 时，通用的数学和软技能代码跑的是父类的，只有专业课跑的是子类自己的。

#### 形象化理解（生动语言）

- **专业化描述**：父类定义了算法的不变式（Invariant），通过抽象方法定义了变异点（Extension Point）。子类通过重写（Override）变异点来实现多态行为，体现了“好莱坞原则”（Don't call us, we'll call you）——父类控制流程，并在适当时机调用子类代码。
- **生动描述（试卷填空）**：
  - 想象 `BasicEngineering` 是一张**半成品的试卷**。
  - 前面的题目（数学、软技能）老师（父类）已经把标准答案写好了，不可更改，大家抄就是了（代码复用）。
  - 最后一题（专业课）是**填空题**，留了空白。
  - `ComputerScience` 同学拿到试卷，在空白处填上了“Java编程”。
  - `Electronics` 同学拿到试卷，在空白处填上了“数字电路”。
  - 这就保证了整张试卷的结构统一，前面的题不错，后面的题各有特色。

------

### 4. 课件 Q&A 深度解析：验证模式的有效性

通过 PPT 后半部分的 Q&A（第 11-12 页），我们可以验证这个模块是如何完美解决上述问题的。

#### 问题 1：关于重定义 (Redefine)

> 1. In this pattern, I am seeing that subclasses can simply redefine the methods as per their need.
>
>    Is the understanding correct?

> **翻译**：在这个模式中，我看到子类可以根据需要简单地重新定义方法。这种理解正确吗？

- **专业解读**：正确。这是多态性的基础。子类为特定的步骤提供具体的实现细节。这解决了**灵活性**问题，允许在不破坏整体流程的前提下定制细节。

#### 问题 3：抽象方法 vs 具体方法 (Hooks 钩子方法)

> In the abstract class BasicEngineering, only one method is abstract, other two methods are concrete methods. What is the reason behind it?
>
> ...Suppose you want to add some more methods... but you want to work on those methods if and only if, the child classes need them otherwise you will ignore them.

> **翻译**：在抽象类 BasicEngineering 中，只有一个方法是抽象的，其他两个是具体方法。这是为什么？...假设你想添加更多方法...但你希望仅当子类需要它们时才执行，否则忽略它们。

- **这解决了什么现实问题？**：并非所有的通用步骤都是强制的。有些步骤是**可选的**。

- **场景（博士课程例子）**：

  - \> 3 博士课程中，如果学生已有某种资格，可能不需要修某些基础课。

    

    

- **解决方案（Hook 钩子）**：

  - 在父类中定义一个默认不做任何事（或返回 true/false）的具体方法，称为**钩子（Hook）**。
  - 如果子类不重写它，就使用父类的默认行为（比如什么都不做，或者默认要修课）。
  - 如果子类需要特殊处理（比如免修），则重写这个钩子。
  - **UML 意义**：这极大地增加了模板的灵活性，避免了子类被迫实现它们不需要的抽象方法。

#### 问题 4 & 5：优势与挑战

> Looks like this pattern is similar to Builder pattern.
>
> What are the key advantages...

- **解决的核心矛盾**：模板方法是**行为型模式**（关注算法流程），而建造者模式是**创建型模式**（关注对象构造）。
- **优势总结**：
  1. **复用代码**：将公共行为上移到父类（解决冗余）。
  2. **封装不变部分，扩展可变部分**：符合开闭原则（Open-Closed Principle）。

------

### 总结

通过这个课件的学习，你可以理解**模板方法模式**在软件设计中扮演着“总指挥”的角色。它通过一个抽象父类制定了“游戏规则”（UML 中的 `BasicEngineering`），强制所有参与者（子类 `Electronics`, `CS`）必须遵守这个流程，同时又大度地允许参与者在特定的环节（抽象方法）发挥自己的个性。这有效地解决了复杂系统中**流程标准不统一**和**大量代码重复**的现实问题。

下一步建议：

既然你已经理解了原理，你是否希望我为你展示一段基于课件中“工程课程”或“披萨制作”的 Java 代码实现，特别是包含“钩子方法（Hook）”的实现，以加深对 Q&A 中第 3 点的理解？