# 计算机语言处理基础概念

## 1. 核心定义

- **编译器 (Compilers):** 将高级代码转换为机器码
- **解释器 (Interpreters):** 直接逐行执行高级代码
- **汇编器 (Assemblers):** 将汇编语言转换为机器码
- **预处理器 (Preprocessors):** 在实际编译之前进行转换 (例如 `#define`，出现在 C 语言中)

---

## 2. 编译器 / 解释器的区别

| 比较维度     | 编译器 (Compiler)              | 解释器 (Interpreter)            |
| :----------- | :----------------------------- | :------------------------------ |
| **执行**     | 直接翻译整个程序               | 逐行读取并执行                  |
| **速度**     | 编译后执行速度加快             | 速度有所减慢                    |
| **检测错误** | 在程序运行前 (Static Checking) | 在程序运行中 (Dynamic Checking) |
| **输出**     | 机器码                         | 中间代码 (字节码/IL)            |
| **例子**     | C / C++                        | Python、JavaScript、Java、C#    |

---

## 3. 语言处理工作流程 (以 C 为例)

这个流程展示了从源代码到最终可执行程序的转换过程。

### 流程详解

**Step 1: Source Program (源程序)**
> ↓ **Preprocessor (预处理器)**
> * *处理动作：* 添加宏（例如 `define PI 3.14` 就是将 PI 定义为 3.14）

**Step 2: Modified Source Program (修改后的源程序)**
> ↓ **Compiler (编译器)**
> * *处理动作：* 生成汇编语言

**Step 3: Target Assembly Program (汇编程序)**
> ↓ **Assembler (汇编器)**
> * *处理动作：* 生成机器码

**Step 4: Relocatable Machine Code (可重定位的机器码)**
> ↓ **Linker/Loader (链接器/加载器)**
> * *输入：* 同时引入 Library files (库文件) 和 Relocatable object files (可重定位目标文件)

**Step 5: Target Machine Code (目标机器码)**

---

### (进阶) Mermaid 流程图代码
*如果你的笔记软件支持 Mermaid 图表，可以复制下方代码生成可视化流程图：*

```mermaid
graph TD
    A[Source Program<br>源程序] -->|Preprocessor<br>预处理器| B(Modified Source Program<br>修改后的源程序)
    B -->|Compiler<br>编译器| C(Target Assembly Program<br>汇编程序)
    C -->|Assembler<br>汇编器| D(Relocatable Machine Code<br>可重定位机器码)
    D -->|Linker/Loader<br>链接器与加载器| E[Target Machine Code<br>目标机器码]
    
    Lib[Library files<br>库文件] -.-> D
    
    style A fill:#f9f,stroke:#333
    style E fill:#9f9,stroke:#333
```

这里是图片中内容的完整识别、图表解释以及对应的 Mermaid 流程图。

## **标题：编译器的结构**

**前端 Front-end：分析源代码 (The analysis part 分析部分)**

- 将源程序分解为多个部分，并对其施加语法结构。
- 然后，它使用此结构创建源程序的中间表示形式 intermediate representation
- 如果检测到在语法上格式不正确 syntactically ill formed 或语义上不健全 semantically unsoun (注：原文此处拼写似为 unsoun，应为 unsound) 会提供消息使用户采取纠正措施
- 收集有关源程序的信息，并将其实存储在称为符号表 symbol table 中，该数据结构与中间表示一起传递给合成部分



**后端 Back-end：生成和优化目标代码 (The synthesis part 合成部分)**

- 从中间表示和符号表中的信息构建所需的目标程序。

**下图展示了编译器的编译顺序及产物**



position = initial + rate * 60



1. **character stream** (字符流)

   - ⬇
   - **Lexical Analyzer** (词法分析器)
   - ⬇
   - **token stream** (记号流) -> 对应示例：`⟨id, 1⟩ ⟨=⟩ ⟨id, 2⟩ ⟨+⟩ ⟨id, 3⟩ ⟨*⟩ ⟨60⟩`

2. **Syntax Analyzer** (语法分析器)

   - ⬇
   - **syntax tree** (语法树) -> 对应示例：(展示了赋值、加法、乘法的树状结构)

3. **Semantic Analyzer** (语义分析器)

   - ⬇
   - **syntax tree** (语法树 - 含语义标注) -> 对应示例：(在 `60` 处增加了 `inttofloat` 的类型转换节点)

4. **Intermediate Code Generator** (中间代码生成器)

   - ⬇

   - **intermediate representation** (中间表示) -> 对应示例：

     ```
     t1 = inttofloat(60)
     t2 = id3 * t1
     t3 = id2 + t2
     id1 = t3
     ```

5. **Machine-Independent Code Optimizer** (机器无关代码优化器)

   - ⬇

   - **intermediate representation** (中间表示 - 优化后) -> 对应示例：(常量折叠优化)

     ```
     t1 = id3 * 60.0
     id1 = id2 + t1
     ```

6. **Code Generator** (代码生成器)

   - ⬇

   - **target-machine code** (目标机器代码) -> 对应示例：

     ```
     LDF R2, id3
     MULF R2, R2, #60.0
     LDF R1, id2
     ADDF R1, R1, R2
     STF id1, R1
     ```

7. **Machine-Dependent Code Optimizer** (机器相关代码优化器)

   - ⬇
   - **target-machine code** (最终目标代码)

------

### 2. 图表解释

这张图片中的主图表是一个**垂直流程图**，它非常清晰地阐述了**编译器（Compiler）的工作流程和各个阶段**。

- **图表体现的知识点**：
  1. **编译的阶段性**：编译过程不是一步到位的，而是分成了词法分析、语法分析、语义分析、中间代码生成、代码优化和代码生成等连续的阶段。
  2. **数据流的转换**：展示了输入（源代码字符流）如何在每个阶段被转换成不同的形式（Token流 -> 语法树 -> 中间代码 -> 汇编/机器码）。
  3. **理论与实例结合**：左侧是通用的抽象流程（如 "Syntax Analyzer"），右侧则是具体的代码 `position = initial + rate * 60` 在该阶段的具体形态（如具体的语法树结构）。这帮助学习者理解抽象概念在实际代码中是如何体现的（例如语义分析阶段自动加入了 `inttofloat` 类型转换）。

------

### 3. Mermaid 流程图





```
graph TD
    %% 定义样式
    classDef box fill:#f9f9f9,stroke:#333,stroke-width:2px;
    classDef data fill:#ffffff,stroke:none;

    %% 节点定义
    Start[character stream]:::data
    Lex[Lexical Analyzer]:::box
    Token[token stream]:::data
    Syn[Syntax Analyzer]:::box
    Tree1[syntax tree]:::data
    Sem[Semantic Analyzer]:::box
    Tree2[syntax tree]:::data
    ICG[Intermediate Code Generator]:::box
    IR1[intermediate representation]:::data
    Opt1[Machine-Independent\nCode Optimizer]:::box
    IR2[intermediate representation]:::data
    CG[Code Generator]:::box
    Target1[target-machine code]:::data
    Opt2[Machine-Dependent\nCode Optimizer]:::box
    End[target-machine code]:::data

    %% 连接关系
    Start --> Lex
    Lex --> Token
    Token --> Syn
    Syn --> Tree1
    Tree1 --> Sem
    Sem --> Tree2
    Tree2 --> ICG
    ICG --> IR1
    IR1 --> Opt1
    Opt1 --> IR2
    IR2 --> CG
    CG --> Target1
    Target1 --> Opt2
    Opt2 --> End
```

**Lexical Analysis 词法分析**

- 将源代码分解为标记（标识符、关键字、符号）。
- 删除空格和注释。
- 使用正则表达式和有限自动机。

**Syntax Analysis 语法分析**

- 构建解析树或抽象语法树（AST）。
- 检查令牌序列 token sequence 是否符合语法规则。

**Semantic Analysis 语义分析**

- 确保语义的正确性（例如，类型检查、作用域解析）。
- 构建并维护一个符号表 symbol table。

**Intermediate Code Generation 中间代码生成**

- 生成与机器无关的表示形式（例如，三地址代码）。
- 便于优化和移植。

**Code Optimization 代码优化**

- 提高性能（例如，循环展开、删除冗余代码）。
- 可能是与机器无关的，也可能是特定于某台机器的。（速度更快/能耗越低）

**Code Generation 代码生成**

- 将中间代码转换为机器代码。
- 负责指令选择和寄存器分配。

**Code Linking and Assembly 代码链接与汇编**

- 链接过程：将多个目标文件和库文件组合成一个可执行文件。它会解决符号引用（例如，跨文件的函数调用、库调用）
- 编译过程：将中间代码转换为汇编代码，然后再转换为机器代码（目标代码）。汇编程序会将此代码转换为目标文件（.o 或 .obj）