# 03 Lexical Analysis (词法分析)

### 核心概念文本识别

词法分析：源代码转换成词法单元 (tokens) 的过程。它通过将输入字符串划分成子字符串 (即词素 Lexeme) 并识别每个词素的词法单元类型，删除空格和注释。

在编译过程中，可能还会记录行号、插入错误消息或执行宏扩展等。

- **词法单元 (Token)**：一个由词法单元名称和可选属性值组成的对。它是抽象符号 (如：Identifier、Keyword)。
- **词素 (Lexeme)**：源代码中与某个词法单元的模式匹配的字符序列。
- **模式 (Pattern)**：描述词法单元的词素形式的规则。

------

### 图表 1：Token, Lexeme, Pattern 示例表

图表解释：

这个黑色背景的表格通过三个具体的例子，直观展示了Token（抽象类别）、**Lexeme（具体代码）和Pattern（匹配规则）**三者之间的对应关系。

- **第一行 (关键字)**：展示了 `if` 作为一个关键字，其具体的代码也是 `if`，规则就是匹配字符 "if"。
- **第二行 (标识符)**：展示了变量名（如 `total`）属于 Identifier 类型。它体现的知识点是**正则表达式**的应用，即标识符通常由字母或下划线开头，后跟字母、数字或下划线 (`[a-zA-Z_][a-zA-Z0-9_]*`)。
- **第三行 (数字)**：展示了数字常量（如 `42`）属于 Number 类型，规则是匹配一个或多个数字 (`[0-9]+`)。

**表格内容识别：**

| **Token Type** | **Lexeme** | **Pattern**              |
| -------------- | ---------- | ------------------------ |
| Keyword        | if         | if                       |
| Identifier     | total      | `[a-zA-Z_][a-zA-Z0-9_]*` |
| Number         | 42         | `[0-9]+`                 |

------

### 图表 2：构造顺序流程

文本识别：

构造顺序：LEXER $\rightarrow$ REGEX $\rightarrow$ NFA $\rightarrow$ DFA $\rightarrow$ TABLES

图表解释：

这行文字描述了构建一个词法分析器（Lexer）的标准工程与理论流程：

1. **LEXER**: 确定要构建词法分析器。
2. **REGEX**: 使用**正则表达式**定义词法规则。
3. **NFA**: 将正则表达式转化为**非确定有限自动机**。
4. **DFA**: 将 NFA 转化为**确定有限自动机**（这是计算机可执行的核心模型）。
5. **TABLES**: 最终将 DFA 实现为**转换表**（代码中的查找表）。

**Mermaid 流程图：**

代码段

```
graph LR
    A[LEXER<br>词法分析器] --> B[REGEX<br>正则表达式]
    B --> C[NFA<br>非确定有限自动机]
    C --> D[DFA<br>确定有限自动机]
    D --> E[TABLES<br>转换表]
    
    style A fill:#f9f,stroke:#333
    style E fill:#9ff,stroke:#333
```

------

### 图表 3：词法分析 vs 语法分析对比

文本识别：

词法分析 Lexical 与 语法分析 Syntax 的对比

| **比较维度** | **词法分析 (Lexical Analysis)** | **语法分析 (Syntax Analysis)**              |
| ------------ | ------------------------------- | ------------------------------------------- |
| **输入**     | 字符 (Characters)               | 词法单元 (Tokens)                           |
| **输出**     | 词法单元 (Tokens)               | 解析树 (Parse Tree)                         |
| **技术**     | 正则表达式 / DFA                | 上下文无关文法 / 解析表 (CFG / Parse Table) |
| **错误**     | 词法错误 (Lexical)              | 语法错误 (Syntax)                           |

图表解释：

这部分内容是一个隐式的对比表，体现了编译器前端两个最重要阶段的区别：

- **上下游关系**：词法分析的输出（Token）正是语法分析的输入，体现了**流水线**的工作模式。
- **理论复杂度**：词法分析处理的是简单的线性结构（使用正则/DFA），而语法分析处理的是嵌套结构（需要更复杂的上下文无关文法 CFG）。

**Mermaid 关系图 (体现输入输出流转)：**

代码段

```
graph TD
    subgraph 阶段1_词法分析
    Input1(字符 Characters) --> Process1[正则/DFA]
    Process1 --> Output1(词法单元 Tokens)
    end

    subgraph 阶段2_语法分析
    Output1 --> Process2[CFG/解析表]
    Process2 --> Output2(解析树 Parse Tree)
    end
    
    style Process1 fill:#eee,stroke:#333
    style Process2 fill:#eee,stroke:#333
```







****

## **LEXER 词法规范 (Lexical Specification) $\rightarrow$ 正则表达式 (REGEX) ？**

1. **为每个标记写一个正则表达式**
   - Number = digit+
   - Keyword = 'if' + 'else' + ...
   - Identifier = letter (letter + digit)*
   - OpenPar = '('
2. **构造 R，匹配所有词汇的词汇，** R = Keyword + Identifier + Number + ...
3. **如果遇到错误：**
   - 原则一（最长匹配原则）：选取能构成词素的最长的字符串。
   - 原则二（优先顺序原则）：使用最先列出的（优先级最高的）规则

有限自动机：{$\Sigma$字母表, S状态集, n起始状态, F接受状态集, $\delta$状态转移函数集}

DFA和NFA的区别：

1. DFA在给定状态和输入下，正好有一个转移；NFA都行
2. 不允许 $\epsilon$-Moves

## **如何将正则表达式 (Regex) 转化为高效词法分析器(表格)？**

正则 $\rightarrow$ NFA：使用Thompson算法(3种情况)

(此处有一张 NFA 图示，对应 $(ab \cup a)^$)*

**NFA $\rightarrow$ DFA：子集构造算法(<u>想要看zcy笔记点这里</u>)**

DFA $\rightarrow$ 表格T：

(此处左侧为 DFA 状态图，右侧为对应的转换表)

(表格内容)

| | 0 | 1 |

|---|---|---|

| S | T | U |

| T | T | U |

| U | T | U |

：

1. **NFA 示意图 (右中部分)**
   - **内容**：这是一个非确定性有限自动机（NFA）的图示，具体是针对正则表达式 $(ab \cup a)^*$ 的 Thompson 构造结果。图中有多个状态（圆圈）和带有 $\epsilon$（空串）的边。
   - **体现知识点**：展示了 **Thompson 算法** 的结果。它体现了如何通过引入 $\epsilon$ 转换，将复杂的正则逻辑拆解为标准化的状态流转。虽然机器难以直接高效运行它，但它易于从正则生成。
2. **DFA 转表格示意图 (底部)**
   - **内容**：左侧是一个简单的 DFA（确定性有限自动机）状态图，包含 S, T, U 三个状态和 0, 1 两个输入。右侧是一个表格，行头是状态 (S, T, U)，列头是输入 (0, 1)，单元格内容是下一个状态。
   - **体现知识点**：展示了 **DFA 的实现方式**。计算机在词法分析时，实际上是查表（Table Lookup）。这个图直观地说明了“状态图”在内存中是如何存储的（即二维数组/转换表）。这是编写 Lexer 程序的核心数据结构。

------

### 

代码段

```
graph TD
    %% 样式定义
    classDef steps fill:#f9f9f9,stroke:#333,stroke-width:2px;
    classDef logic fill:#e3f2fd,stroke:#1565c0,stroke-dasharray: 5 5;

    %% 主流程：从规范到表格
    subgraph Pipeline [Lexer 生成流水线]
        Spec[Lexical Specification\n词法规范] -->|定义规则| Regex[Regular Expression\n正则表达式 R]
        Regex -->|Thompson 算法| NFA[NFA\n非确定性有限自动机]
        NFA -->|子集构造算法| DFA[DFA\n确定性有限自动机]
        DFA -->|序列化/编码| Table[Transition Table\n转换表 T]
    end

    %% 细节补充
    subgraph Rules [匹配原则]
        Rule1[最长匹配原则\nMaximal Munch]
        Rule2[优先顺序原则\nPriority Rule]
    end
    
    subgraph Definition [自动机五元组]
        Tuple["{ Σ, S, n, F, δ }"]
    end

    %% 关联
    Regex -.-> Rules
    NFA -.-> Tuple
    DFA -.-> Tuple

    %% 解释性连接
    NFA -- "允许 ε-Moves\n多路径" --> DFA
    DFA -- "唯一转移\n无 ε-Moves" --> Table
```

这是对你上传的三张图片的完整识别、图表含义解释以及针对核心知识点（重点是第三张图的语法分析与歧义处理）的 Mermaid 流程图。

------

### 

**1. 文字识别**

**LEXER 词法规范 (Lexical Specification) $\rightarrow$ 正则表达式 (REGEX) ？**

1. **为每个标记写一个正则表达式**
   - Number = digit+
   - Keyword = 'if' + 'else' + ...
   - Identifier = letter (letter + digit)*
   - OpenPar = '('
2. **构造 R，匹配所有词汇的词汇，** R = Keyword + Identifier + Number + ...
3. **如果遇到错误：**
   - 原则一（最长匹配原则）：选取能构成词素的最长的字符串。
   - 原则二（优先顺序原则）：使用最先列出的（优先级最高的）规则

**有限自动机：{$\Sigma$字母表, S状态集, n起始状态, F接受状态集, $\delta$状态转移函数集}**

**DFA和NFA的区别：**

1. DFA在给定状态和输入下，正好有一个转移；NFA都行
2. 不允许 $\epsilon$-Moves

**如何将正则表达式 (Regex) 转化为高效词法分析器(表格)？**

- **正则 $\rightarrow$ NFA：使用Thompson算法(3种情况)**
  - *(图示：$(ab \cup a)^*$ 的 NFA 状态图)*
- **NFA $\rightarrow$ DFA：子集构造算法(<u>想要看zcy笔记点这里</u>)**
- **DFA $\rightarrow$ 表格T：**
  - *(图示：DFA 状态图及其对应的二维转换表)*

**2. 图表解释**

- **NFA 状态图 (右中)**：展示了正则表达式 $(ab \cup a)^*$ 对应的非确定性有限自动机。体现了 Thompson 算法如何通过 $\epsilon$ 边将简单的正则部件组合成复杂逻辑。
- **DFA 转表格 (右下)**：体现了**词法分析器的实现原理**。计算机程序通过查二维数组（状态转换表）来模拟状态机的运行，行代表当前状态，列代表输入字符，单元格存储下一个状态。

------

### 



## 局限

正则语言无法计数，例如无法识别 $L=\{a^n b^n\}$ 这种语言 （zcy：用什么解决？）

## **语法分析器 Parser**

- 语法分析器将词法分析器输出的词法单元流（tokens）作为输入
- 通常输出抽象语法树（Abstract Syntax Tree, AST）

## 上下文无关文法 CFG: {终结符, 非终结符, 开始符号, 产生式} 

根据推导出解析树的顺序，我们又可以分为 Left-Most 和 Right-Most （就是从左边还是右边推导）



如果输入字符串可以对应多棵解析树，那么就是歧义的（Ambiguity） $\rightarrow$

($E \rightarrow E+E | E*E | (E) | id$ 比如右边的例子，是因为优先级不同)

(图示：针对 id * id + id 生成的两棵结构不同的树)

解决最好的办法就是重写规则，使其符合规定的优先级

$E \rightarrow E+T | E'$

$E' \rightarrow id * E' | id | (E) * E' | (E)$

**有时候，可能会出现多重匹配：if E1 then if E2 then E3 else E4**

**编译器工具通常允许使用更自然的文法，但同时提供优先级（Precedence）和结合性（Associativity）声明来手动解决歧义，从而避免重写文法。**

例如：$E \rightarrow E+E | int$ 则不能出现右边这种情况

Left associativity declaration: %left+

(图示：左侧为左结合树[正确]，右侧为右结合树[打叉])

例如：$E \rightarrow E+E | E*E | id$ 则不能出现左边这种情况

Precedence declaration: %left + (也就是最下面一定是乘)

%left *

(图示：左侧为加法在下乘法在上[打叉]，右侧为乘法在下加法在上[正确])

**2. 图表解释 (核心知识点)**

这一页的图表非常关键，主要解释了**语法歧义性 (Ambiguity)** 及其**解决方案**：

1. **推导树对比图 (中间部分)**：
   - **内容**：展示了同一个输入字符串（如 `id * id + id`）利用同一套文法，可以画出两棵不同形状的树。
   - **体现知识点**：**歧义性 (Ambiguity)**。如果不规定优先级，编译器不知道是先算乘法 `(id*id)+id` 还是先算加法 `id*(id+id)`。
2. **结合性图示 (左下 %left+)**：
   - **内容**：展示了 `int + int + int` 的两种树形。
   - **体现知识点**：**结合性 (Associativity)**。`%left` 表示左结合，树应该向左下生长（即 `(a+b)+c`）。图中右侧向右下生长的树被红叉划掉，表示违规。
3. **优先级图示 (右下 %left+ %left*)**：
   - **内容**：展示了 `int + int * int` 的两种树形。
   - **体现知识点**：**优先级 (Precedence)**。在语法树中，**越靠近底部的节点越先被计算**。因为 `*` 优先级高于 `+`，所以 `*` 的子树应该在 `+` 的下面。图中左侧将 `+` 放在底部（先算加法）被红叉划掉，表示违规。

------

### Mermaid 流程图

这个流程图总结了第三张图的核心逻辑：**从正则的局限性到语法分析，以及如何处理语法歧义**。

代码段

```
graph TD
    %% 样式定义
    classDef limit fill:#ffcdd2,stroke:#c62828,stroke-width:2px;
    classDef phase fill:#e1f5fe,stroke:#01579b,stroke-width:2px;
    classDef problem fill:#fff9c4,stroke:#fbc02d,stroke-dasharray: 5 5;
    classDef solution fill:#c8e6c9,stroke:#2e7d32,stroke-width:2px;

    %% 流程节点
    Step1[正则语言 Regular Language]:::limit
    Limit(局限: 无法计数 e.g. a^n b^n)
    
    Step2[语法分析 Parser]:::phase
    Input(输入: Token 流)
    Output(输出: AST 抽象语法树)
    
    CFG[上下文无关文法 CFG]:::phase
    
    Problem[歧义性 Ambiguity]:::problem
    Desc(同一字符串对应多棵解析树\n例如: id * id + id)
    
    subgraph Solutions [解决歧义的两种方法]
        Sol1[方法一: 重写文法]:::solution
        Sol1Detail(引入中间项 Term/Factor\n明确层级)
        
        Sol2[方法二: 声明规则]:::solution
        Sol2Detail(保持自然文法\n声明优先级 Precedence\n声明结合性 Associativity)
    end
    
    Result[唯一确定的 AST]:::phase

    %% 连接关系
    Step1 -- 无法处理嵌套结构 --> Limit
    Limit -- 引入更强工具 --> Step2
    Step2 -- 基于 --> CFG
    Input --> Step2
    Step2 --> Output
    
    CFG -- 可能产生 --> Problem
    Problem -- 导致语义不清 --> Desc
    
    Problem ==> Sol1
    Problem ==> Sol2
    
    Sol1 --> Sol1Detail
    Sol2 --> Sol2Detail
    
    Sol1Detail --> Result
    Sol2Detail --> Result
    
    %% 补充图表概念解释
    Sol2Detail -.->|%left+| Assoc(结合性: 决定同级运算顺序\n如 a+b+c -> a+b +c)
    Sol2Detail -.->|%left * > %left +| Prec(优先级: 决定不同运算顺序\n高优先级在树的底部)
```