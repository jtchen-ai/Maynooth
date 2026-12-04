# 4 CS357FZ: 谓词逻辑 (Predicate Logic)



福州大学 / 梅努斯大学 (Maynooth University)

讲师: Mahwish Kundi (Mahwish.Kundi@mu.ie)

------



## 第一章：命题逻辑回顾 (Recap - Proposition Logic)



命题逻辑处理的是简单的语句（命题），这些语句要么是真，要么是假。

- 每个命题由一个符号表示，如 $P, Q, R$ 等。
- 命题内部没有变量或内部结构。

**示例：**

- $P$: "正在下雨。"
- $Q$: "地面是湿的。"
- $\neg P$: "没有下雨。"
- $P \rightarrow Q$: "如果正在下雨，那么地面是湿的。"
- $P \land Q$: "正在下雨且地面是湿的。"



### 1.1 命题逻辑的局限性



命题逻辑无法表达涉及**变量**或**数量**的语句。

**示例：**

- "$x$ 是偶数。"
- "所有的鸟都会飞。"

因此，我们需要**谓词逻辑 (Predicate Logic)** 来处理带有变量和量词的语句。

------



## 第二章：谓词逻辑概述 (Introduction to Predicate Logic)





### 2.1 背景



谓词逻辑（一阶逻辑）的基础由 **Gottlob Frege** 和 **Charles Sanders Peirce** 独立开发。

- 谓词逻辑在 1885 年由 Peirce 明确提出，但随后被遗忘。
- 后来在希尔伯特 (Hilbert) 1917/18 年的讲座中被重新独立发现。



### 2.2 定义与特点



- **扩展性**：通过引入量词和谓词扩展了命题逻辑。
- **描述能力**：能够描述对象之间的关系和属性。
- **谓词**：谓词是包含一个或多个变量的语句，在为这些变量指定具体值之前，它既不是真也不是假。



### 2.3 应用领域



- 形式化验证与定理证明
- 数学
- 数据库查询
- 知识表示



### 2.4 为什么要使用谓词逻辑？



1. **量化 (Quantification)**：允许使用量词（例如 $\forall, \exists$）对变量进行陈述。
2. **更丰富的表达能力 (Richer Expressiveness)**：处理涉及对象及其属性的复杂命题。
3. **结构化信息 (Structured Information)**：将语句分解为谓词，以便更清晰地表示。
4. **形式化证明与推理 (Formal Proofs and Reasoning)**：为更全面的证明和推理提供框架。



### 2.5 动机：为什么需要更多逻辑？



考虑以下论证：

1. 如果正在下雨，且简 (Jane) 没有带伞，那么她会被淋湿。
2. 简没有湿。正在下雨。因此，简带了她的伞。

**更通用的逻辑形式：**

1. 如果正在下雨，且**一个人**没有带**他们的**伞，那么**他们**会被淋湿。

2. 简没有湿。正在下雨。因此，简带了她的伞。

   (注：命题逻辑难以捕捉这种通用规则中的“人”与“伞”的关系)

------



## 第三章：谓词逻辑的构成 (Components of Predicate Logic)



谓词逻辑是用于讨论**事物 (things)** 以及**事物之间关系 (relationships)** 的逻辑。



### 3.1 核心元素表



| **类别**                 | **示例**                                                     | **表示方法**                       |
| ------------------------ | ------------------------------------------------------------ | ---------------------------------- |
| **事物 (Things)**        | 伞, 一只猫, Tom, Jane...                                     | 变量 (Variables), 常量 (Constants) |
| **关系 (Relationships)** | 有 (has), 是一个 (is-a), ...的父亲 (father-of), 在同一房间 (in-the-same-room-as), 比...老 (older-than), ...的成员 (member-of) | 谓词 (Predicates)                  |



### 3.2 运算符 (Operators)



| **符号**          | **读作**       | **名称**                          |
| ----------------- | -------------- | --------------------------------- |
| $\wedge$          | and            | 合取 (Conjunction)                |
| $\lor$            | or             | 析取 (Disjunction)                |
| $\neg$            | not            | 否定 (Negation)                   |
| $\Rightarrow$     | implies        | 蕴含 (Implication)                |
| $\Leftrightarrow$ | if-and-only-if | 等价 (Equivalence)                |
| $\forall$         | for-all        | 全称量词 (Universal quantifier)   |
| $\exists$         | there-exists   | 存在量词 (Existential quantifier) |

------



## 第四章：从谓词到命题 (Predicate to Proposition)





### 4.1 基本概念



谓词是一个包含变量的语句，当为这些变量代入特定值时，它就变成了命题。

谓词可以表示不同类型的关系，包括不等式，例如：

- $x > y$ ($x$ 大于 $y$)
- $x < y$ ($x$ 小于 $y$)

通常使用 $F, C, P$ 等符号来表示谓词函数，但任何符号、字母或常量都可以使用。



### 4.2 谓词如何转化为命题



- 谓词本身不是一个完整的真值陈述，因为它包含变量（例如 $x > 5$）。
- 一旦变量被**常量（特定值）**替换，谓词就转化为一个可以判断真假的命题。

**示例：**

- **谓词**：$P(x): x > 5$
- **代入**：
  - 如果 $x=8$，则 $P(8) \rightarrow "8 > 5"$ → **真 (True)**
  - 如果 $x=3$，则 $P(3) \rightarrow "3 > 5"$ → **假 (False)**

------



## 第五章：谓词逻辑的基础属性 (Fundamental Attributes)



谓词逻辑通过以下方式对世界进行建模：

1. **对象 (Objects)**
2. **属性 (Properties)**
3. **关系 (Relations)**
4. **函数 (Functions)**

**具体示例：**

- **对象**：学生、讲座、公司、汽车...
- **关系**：...的兄弟 (Brother-of)、比...大 (bigger-than)、在...外面 (outside)、...的一部分 (part-of)、拥有颜色 (has-color)...
- **属性**：蓝色的 (blue)、椭圆的 (oval)、偶数的 (even)、大的 (large)...
- **函数**：...的父亲 (father-of)、最好的朋友 (best-friend)、另一半 (second-half)、比...多一个 (one-more-than)...



### 5.1 符号系统 (Symbols)



- **变量符号**：$x, y, foo$
- **连接词**：not ($\neg$), and ($\wedge$), or ($\lor$), implies ($\rightarrow$), if and only if (双条件 $\leftrightarrow$)
- **量词**：全称 $\forall x$ (Ax) 或 存在 $\exists x$ (Ex)

------



## 第六章：项 (Terms)



项代表现实世界中的个体。



### 6.1 项的类型



1. **常量符号 (Constant symbol)**：例如 $a, b, 5, John$。
2. **变量符号 (Variable symbol)**：例如 $x, y, z$。
3. **函数 (Function)**：接受 $n$ 个输入（项）并返回一个结果。
4. **基项 (Ground term)**：不包含任何变量的项。

**示例：**

- **常量**：Ali
- **变量**：$x$
- **函数**：$FatherOf(x)$
- **基项**：$FatherOf(Ali)$



### 6.2 常量 (Constant) 详解



- 常量是域中特定、固定对象的名称。
- 它总是指向同一个对象。
- 通常使用小写字母 ($a, b, c...$) 或专有名词 ($Alice, Paris, 5$) 表示。
  - *域是人*：Ali, Sara 是常量。
  - *域是数字*：3, 5, $\pi$ 是常量。



### 6.3 变量 (Variable) 详解



- 变量代表域中任意或未知的对象。
- 它可以根据上下文（或量词如 $\forall$ 和 $\exists$）取不同的值。
- 通常用 $x, y, z$ 表示。
  - *域是学生*：$x$ 可能是 Ali, Sara 或 John。
  - *域是数字*：$y$ 可能是 2, 10 或任何整数。



### 6.4 函数 (Function) 详解



- 函数将域中的一个或多个对象映射到域中的另一个对象。
- 它接受输入（项）并返回一个新的项（对象）。
- 通常表示为 $f(x), g(x,y), h(x,y,z)$。
  - **示例**：$FatherOf(x)$ → 返回 $x$ 的父亲。如果 $x=Alex$，则 $FatherOf(Alex) = Adam$。
  - **示例**：$Add(x,y)$ → 返回 $x$ 和 $y$ 的和。$Add(3,5)=8$。



### 6.5 为什么需要项？



- **谓词**表达属性或关系。
- **项**（常量、变量或函数）代表对象。
- 它们结合在一起形成可以为真或为假的语句。

**组合示例：**

- **常量场景**：谓词 $Student(x)$ 表示 "$x$ 是学生"。项 $Alex$（常量）。$Student(Alex) \rightarrow$ "Alex 是学生"。
- **变量场景**：谓词 $Loves(x, y)$ 表示 "$x$ 爱 $y$"。项 $x, y$（变量）。$Loves(Alex, y) \rightarrow$ "Alex 爱某人 ($y$)"。

------



## 第七章：谓词类型 (Predicate Types)



谓词是写成 $p(x_{1}, x_{2}, ..., x_{n})$ 形式的逻辑函数，根据其参数返回真或假。参数的固定数量 ($n$) 称为其**元数 (arity)**。



### 7.1 零元谓词 (Nullary Predicate, 0-arity)



- 没有参数的谓词。
- 表示与对象无关的事实或条件。
- 总是评估为真或假。
- 它本质上就是一个命题。
  - **示例**：Rainy (下雨), Holiday (假期)。
  - 逻辑中的 True 或 False 常量可以看作零元谓词。



### 7.2 一元谓词 (Unary Predicate, 1-arity)



- 有一个参数的谓词。
- 描述域中单个对象的属性或特征。
- 常用于逻辑和 AI 中对对象进行分类。
  - **示例**：$Student(Alex)$ ("Alex 是学生"), $Prime(7)$ ("7 是素数"), $Tall(x)$ ("x 是高的")。



### 7.3 二元谓词 (Binary Predicate, 2-arity)



- 有两个参数的谓词。
- 表示两个对象之间的关系。
- 由于许多现实世界的关系涉及两个实体，因此被广泛使用。
  - **示例**：$Loves(Alex, Zara)$, $GreaterThan(7,5)$, $BrotherOf(x, y)$, $Married(John, Mary)$。

------



## 第八章：谓词逻辑公式 (Formulas in Predicate Logic)



在谓词逻辑中，公式是使用谓词、项、逻辑连接词和量词构建的。



### 8.1 构建示例



- **基本**：$P(a)$ ("a 是一个人")。
- **合取**：$P(a) \land Q(a,b)$ ("a 是一个人且 a 是 b 的父母")。
- **析取**：$P(a) \lor Q(b)$ ("要么 a 是一个人，要么 b 是一个人")。
- **蕴含**：$P(a) \rightarrow Q(a,b)$ ("如果 a 是一个人，那么 a 是 b 的父母")。
- **否定**：$\neg P(a)$ ("a 不是一个人")。
- **全称量化**：$\forall x P(x)$ ("对于所有的 x，x 是一个人")。
- **存在量化**：$\exists x P(x)$ ("存在一个 x，使得 x 是一个人")。

------



## 第九章：量词 (Quantifiers)



量词指定了谓词在一系列元素中为真的范围。谓词的变量由量词量化。



### 9.1 全称量词 (Universal Quantifier, $\forall$)



- 表示谓词对给定域中的**所有**元素都为真。
- 符号 $\forall$ 意为 "对于所有" 或 "对于每一个"。
- **语法**：$\forall x P(x)$ 读作 "对于所有 x，P(x) 为真"。
  - **示例**：设 $P(x)$ 为 "$x$ 是正数" ($x > 0$)。全称量化写作 $\forall x (x > 0)$。



### 9.2 存在量词 (Existential Quantifier, $\exists$)



- 表示域中**至少有一个**元素使得给定的谓词为真。
- 符号 $\exists$ 意为 "存在" 或 "至少有一个"。
- **语法**：$\exists x P(x)$ 读作 "存在一个 x，使得 P(x) 为真"。
  - **示例**：设 $P(x)$ 为 "$x$ 是素数"。语句 $\exists x P(x)$ 在域中包含至少一个素数时为真。

------



## 第十章：解析树与作用域 (Parse Trees & Scope)





### 10.1 解析树 (Parse Trees)



解析树直观地表示谓词逻辑公式的层次结构。

- **步骤**：
  1. 识别主运算符（或根）。
  2. 根据主运算符或规则拆分语句。
  3. 每个组件成为根下的一个分支。
  4. 重复直到达到原子元素（无需进一步划分）。

**示例 1**：$
$$
P(a) \land Q(b)
$$
$

- **根**：合取运算符 ($\land$)。
- **左子节点**：谓词 $P(a)$。
- **右子节点**：谓词 $Q(b)$。

**示例 2**：$
$$
\forall x(P(x) \rightarrow (Q(x) \land R(x)))
$$
$

- **根**：全称量词 ($\forall x$)。
- **子节点**：蕴含 ($\rightarrow$)。
  - **蕴含左侧**：谓词 $P(x)$。
  - **蕴含右侧**：$Q(x)$ 和 $R(x)$ 的合取 ($\land$)。



### 10.2 作用域 (Scope)



- 量词的作用域显示了量词在语句中适用的范围。
- 它表明量词影响语句的哪个部分。
- **示例**：在 $\forall x(P(x) \rightarrow (Q(x) \land R(x)))$ 中，量词 $\forall x$ 的作用域覆盖整个公式。这意味着 $x$ 在该表达式内部的任何地方都是**受约束 (bound)** 的。

------



## 第十一章：替换与翻译 (Substitution & Translation)





### 11.1 替换 (Substitution)



- 替换意味着用特定项（如常量或另一个变量）替换公式中的变量。
- **仅替换自由变量 (free variables)**。
- 量词内部的受约束变量 ($\forall, \exists$) **不**被替换。
- 通过用实际项替换变量，我们可以看到公式的真值。
  - **示例**：给定 $P(x) \rightarrow Q(x)$。将 $x$ 替换为 $a$ 得到 $P(a) \rightarrow Q(a)$。这表达了 "如果 a 具有属性 P，那么 a 也具有属性 Q"。



### 11.2 将英语翻译为一阶逻辑 (Translating English to FOL)



- "每个园丁都喜欢太阳。"

  $
  $$
  \forall x (gardener(x) \rightarrow likes(x, Sun))
  $$
  $

- "所有人都是会死的。"

  $
  $$
  \forall x (Human(x) \rightarrow Mortal(x))
  $$
  $

- "所有紫色蘑菇都是有毒的。"

  $
  $$
  \forall x ((mushroom(x) \land purple(x)) \rightarrow poisonous(x))
  $$
  $

- "所有学生必须通过（且获得学位）。"

  $
  $$
  \forall x [Student(x) \rightarrow (Pass(x) \rightarrow Degree(x))]
  $$
  $

- "至少有一名学生通过了考试。"

  (注：此处对应存在量词)