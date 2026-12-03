# 09  Intermediate Code Generation

## 三地址码 Three-Address Code（TAC）

### 三地址码（TAC）由两个核心概念构成：地址（addresses）+ 指令（instructions）

### 优点：

- ✅ 非常适合代码优化，因为每条指令只涉及一个操作符

- ✅ 适合目标代码生成，可以直接映射到汇编指令

- ✅ 比高级语言更接近机器码，但仍保持可读性

## 地址（Addresses）：

### 表示内存或寄存器中数据的存储位置，变量、常量、临时值Compiler-generated temporary 都用地址表示

### 一共有三种地址的类型：

- 立即寻址（Immediate Addressing）直接存储数值（如 t1 = 5）

- 直接寻址（Direct Addressing）指向一个明确的内存位置（如 t2 = a）

- 间接寻址（Indirect Addressing）指向另一个地址所指向的位置（如 t3 = *a）

	- *a 表示取 a 所指向内存的内容

## 中间代码（Intermediate Code） 是一种介于源代码和目标机器码之间的表示。

### 中间代码的重要性：

- 更容易优化：比高级语言更简单，比机器码更抽象

- 支持目标独立性（portability）：同一个 IR 可以用于不同目标平台

- 便于调试和错误检查：错误定位更清晰

### 两种常见的中间表示形式：

- 抽象语法树 Abstract Syntax Trees (AST)

	- 是一种层次化的树结构，表示程序的语法

	- 内部节点代表操作符（如 +, if, while）

	- 叶子节点代表操作数（如变量、常量）

- 有向无环图 Directed Acyclic Graphs (DAGs)

	- 是一种更高效的表达式表示方式

	- 能识别并共享公共子表达式（subexpressions that occur more than once）

	- 消除重复计算

## 有向无环图 (DAGs)

### 节点（Nodes）：代表计算或变量（如 +, a, b+c）

### 边（Edges）：代表操作之间的依赖关系

### 优化目标：相同的子表达式只计算一次 → 消除冗余计算

- 例如：a + a * (b - c) + (b - c) * d

	- 在 AST 中，b - c 会重复出现两次

	- 但 DAG 会共享这个子表达式。所以：a * (b - c) 和 (b - c) * d 共享同一个 b - c 节点

## 值编号法（Value-Number Method）

### 构建 DAG 的系统化方法，给每个唯一的表达式分配一个“值编号”（value number）每个节点可以用一个记录（record）存储在数组中

### 过程：

- 遍历表达式树

- 为每个唯一的表达式分配一个编号

- 将重复出现的表达式替换为对应的编号

## 指令（Instructions）：

### 是执行操作的命令，如算术、赋值、逻辑判断等

- 在 TAC 中，指令格式为：result = operand1 operator operand2

### 分为

- 算术运算 Arithmetic Operations ：t1 = a + b

- 条件分支 Conditional Branching ：if (t1 == 0) goto L1

- 内存访问  Memory Access：t2 = *a（读取指针指向的内容）

## 标准指令形式：

### 二元赋值指令：x = y op z ，其中op 是二元运算符（+、-、*、/、== 等）

### 一元赋值指令：x = op y，其中op 是一元运算符（-、!、～、<< 2左移、(float))

### 复制指令：x = y 将 y 的值赋给 x

### 无条件跳转：goto L

### 条件跳转（Conditional Jumps）

### if x goto L → 如果 x 为真，则跳转到标签 L

### if False x goto L → 如果 x 为假，则跳转到 L

### 关系比较跳转：if x relop y goto L → 比较 x 和 y，若满足关系（如 <）则跳转

### 过程调用与返回

### 参数传递：param x（将 x 作为参数）

### 函数调用：call p, n（调用过程 p，传入 n 个参数）

### 返回值：return y（可选，y 是返回值）

## 四元组（Quadruple） 最常用的

### 每个指令是一个 4元组：(operator, arg1, arg2, result)

- operator：操作符（如 +, -, *, if, goto）

- arg1, arg2：操作数（变量、常量或临时变量）

- result：结果存储位置（通常是临时变量）

### 优点

- ✅ 易于理解，便于映射到汇编代码

- ✅ 每条指令明确，适合优化（如死代码删除、常量传播）

## 三元组（Triple）需要高效存储和快速访问

### 每个指令是一个 3元组：(operator, arg1, arg2)     ( + , a, b ) → 表示 t1 = a + b

- 注意！三元组不显式存储，结果由指令在列表中的位置决定

- 第一条指令的结果是 t1，第二条是 t2，依此类推

### 优点

-  更紧凑（少一个字段）

- ✅ 适合优化，因为指令可以被直接索引（如重写、替换）

### 缺点

- 不容易修改结果目标（比如把 t1 改成 t2 需要重新编号）

- ❌ 在某些优化中不如四元组灵活

## 类型表达式（Type Expression）

### 用来表示数据类型的抽象形式

- 例如：boolean, char, integer, float, voidint[2][3] → array(2, array(3, integer))的类型表达式如下

## 表示类型（Representing Types）

### 类型表达式用于在中间代码中追踪类型信息所有操作都会根据输入类型推导输出类型

### x = a + b 如果 a 和 b 都是 int，则 x 也是 int

## 类型等价（Type Equivalence）

### 两个类型表达式在结构上等价，

### 当且仅当满足以下任一条件：

- ✅ 它们是相同的基类型

- ✅ 它们是由相同的构造符作用于结构上等价的类型构成的

- ✅ 其中一个是另一个的类型名别名（type name）

## 类型系统（Type Systems）

### 由类型和规则组成

- 类型（types）

	- 基本类型（primitive types）：int, float, char, bool

	- 复合类型（composite types）：数组、记录（struct）、指针、函数

- 规则（rules）：

	- 如何构造新类型（如 array(int)）

	- 如何判断两个类型是否等价（type equivalence）

	- 哪些操作是合法的（valid operations）

### 类型检查通常通过推理规则（inference rules）来定义

### 几种常见类型

### 编译器在编译阶段可以检测到以下常见类型错误：

- ✅ 未声明的变量（Undeclared variables）

- ✅ 不兼容的赋值（Incompatible assignments）

- ✅ 无效的操作符使用（Invalid operator usage）

- ✅ 函数参数数量或类型错误（Wrong number/type of function arguments）

## 类型检查（Type Checking）

### 编译器确保程序中所有操作都符合类型规则的过程。

### 目的

- ✅ 确保操作应用于兼容的操作数

- ✅ 确保表达式求值结果是明确定义的类型

### 过程：

- 为源程序中的每个组件（变量、表达式、函数）分配一个类型表达式

- 检查这些类型是否符合语言的类型系统（type system）——即一组逻辑规则

- 类型系统的作用是：捕获潜在的类型错误，在编译时发现错误

	- 消除运行时类型错误的需求 → 实现强类型语言

	- 强类型语言（strongly typed）：编译器保证接受的程序在运行时不会出现类型错误：C、Java、ML

### 类型：

- 静态（Static）：编译时或合成时进行（如 C、Java）

- 动态（Dynamic）：运行时通过类型推断或检查进行（如 Python、JavaScript）

## 类型转换（Type Conversion）

### 将一个值从一种类型转换为另一种类型的过程

### 类别

- ✅ 隐式（Implicit）：也叫强制转换（coercion） 是由编译器自动进行的类型转换，

	- 通常用于“安全”的转换（如 int → float）

- ✅ 显式（Explicit）：也叫类型转换（casting）是程序员主动指定的类型转换

	- 例如：(int) 3.7，可能会精度损失（Precision loss），截断（Truncation 对于负数：-3.9 → -3，不是四舍五入）

### 在中间代码（如三地址码 TAC）中，类型转换被表示为一元操作符 

- inttofloat：将整数转为浮点数

- floattoint：将浮点数转为整数

- chartoint：将字符转为整数（ASCII）

### 什么时候用

- 当表达式中涉及不同类型的操作数时，编译器需要进行类型转换。

### 两种转换类型

### 类型检查和类型转换

- ✅ 类型检查：确保程序的正确性，防止非法操作（如 int + bool）

- ✅ 类型转换：支持混合类型的表达式，如 int + float → 自动转为浮点数相加

### 两者结合的作用

- ✅ 保持语义意义（semantic meaning）确保程序按预期运行

- ✅ 实现正确的代码生成，生成符合目标机器要求的指令

- ✅ 支持优化，如常量折叠、死代码删除等依赖类型信息

