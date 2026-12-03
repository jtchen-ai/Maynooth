# Top-Down Parsing



## 概念 

从根节点开始，以前序（深度优先）的方式创建解析树的节点，可以将其视为 为输入字符串找到一个最左推导



## 自顶向下和自底向上的解析器的构建都得益FIRST 和 FOLLOW

### **FIRST(A): 所有从A派生出的字符串开头的终结符的集合**

- 如果 X 是终结符：$FIRST(X) = \{X\}$
- 如果 $X \to \varepsilon$：$\varepsilon \in FIRST(X)$
- 如果 $X \to Y_1 Y_2 ... Y_k$：
  - 添加 $FIRST(Y_1)-\{\varepsilon\}$
  - 如果 $\varepsilon \in FIRST(Y_1)$ 则继续添加 $FIRST(Y_2)$，以此类推直到没有 $\varepsilon$
  - 如果所有都有 $\varepsilon$，添加 $\varepsilon$

**对于右图（文法）：**

$E \to T E'$

$E' \to + T E' \mid \varepsilon$

$T \to F T'$

$T' \to * F T' \mid \varepsilon$

$F \to ( E ) \mid \mathbf{id}$

计算结果：

$FIRST(F) = \{(, \mathbf{id}\}$

$FIRST(T') = \{*, \varepsilon\}$

$FIRST(T) = FIRST(F) = \{(, \mathbf{id}\}$

$FIRST(E') = \{+, \varepsilon\}$

$FIRST(E) = \{(, \mathbf{id}\}$

------

### FOLLOW(A): 所有可能紧跟在 A 后面出现的终结符的集合

**重复以下步骤直到没有新符号添加**

- 将 $\$$ 放入 $FOLLOW(S)$ 中，其中 S 是起始符号
- 如果 $B \to \alpha A \beta$：将 $FIRST(\beta) - \{\varepsilon\}$ 添加到 $FOLLOW(A)$
- 如果 $B \to \alpha A \beta$ 且 $\varepsilon \in FIRST(\beta)$：将 $FOLLOW(B)$ 添加到 $FOLLOW(A)$
- 如果 $B \to \alpha A$：将 $FOLLOW(B)$ 添加到 $FOLLOW(A)$

**对于右图（文法同上）：**

$E \to T E'$

$E' \to + T E' \mid \varepsilon$

$T \to F T'$

$T' \to * F T' \mid \varepsilon$

$F \to ( E ) \mid \mathbf{id}$

计算结果：

$FOLLOW(E) = \{), \$\}$

$FOLLOW(E') = \{), \$\}$

$FOLLOW(T) = \{+, ), \$\}$

$FOLLOW(T') = \{+, ), \$\}$

$FOLLOW(F) = \{*, +, ), \$\}$





## 递归下降分析 Recursive-Descent Parsing

为每个非终端使用一个过程查看其输入并决定应用哪个产生式来处理其非终端。

自顶向下的解析的一般形式。从起始符号开始，递归扩展非终结符。

### 文法规则 (Grammar)

#### 图片右侧展示了对应的文法：

- $E \to T E'$
- $E' \to + T E' \mid \varepsilon$
- $T \to F T'$
- $T' \to * F T' \mid \varepsilon$
- $F \to ( E ) \mid \text{id}$









#### 代码实现逻辑 (Pseudo-code)

Python

```
global lookahead # From lexer

def E():
    T()
    E_prime()

def E_prime():
    if lookahead == '+':
        match('+')
        T()
        E_prime()
    # else epsilon-production -> do nothing

def T():
    F()
    T_prime()

def T_prime():
    if lookahead == '*':
        match('*')
        F()
        T_prime()

def F():
    if lookahead == '(':
        match('(')
        E()
        match(')')
    elif lookahead == 'id':
        match('id')
    else:
        error("Expected id or (")

# Full parser call: lookahead = next_token(); E(); if lookahead != '$': error()
```

### 缺点

- 无法处理左递归 ($A \to A\alpha \mid \beta$)，无限循环
- 选择上的歧义，因为未进行左因式分解
- 需要回溯（速度慢）

### 举例

````


---

### 1. 核心隐喻：层层外包的“建筑公司”

想象这是一家处理数学公式的公司。每个**非终结符**（函数）都是公司里的一个层级：

* **`E` (Expression, 表达式)**：**总经理**。他负责搞定整个加法算式。但他不干脏活。
* **`T` (Term, 项)**：**部门经理**。他负责搞定乘法部分。
* **`F` (Factor, 因子)**：**搬砖工**。只有他才真正去读 `id` 或者 `(` 这些字符。
* **`E'` 和 `T'**`：**临时工（后续处理）**。专门负责看屁股后面有没有“加号”或者“乘号”跟着。

**总规则：** 老板调经理，经理调工人。工人读完字符，汇报给经理，经理汇报给老板。

---

### 2. 慢动作回放：解析 `id + id`

假设输入字符串是：`id + id $` （`$` 是结束标记）。
**全局指针 `lookahead` 当前指向第一个 `id**`。

#### **第一幕：总经理 `E` 接单**

程序启动，调用 `E()`。

* **代码**：`E` 里面第一行是 `T()`。
* **人话**：总经理说：“我不管具体数字，那个谁，部门经理 `T`，你先去把开头的数给我读了。”

#### **第二幕：经理 `T` 派活**

进入 `T()`。

* **代码**：`T` 里面第一行是 `F()`。
* **人话**：经理 `T` 也不干活，对搬砖工 `F` 说：“去，看看现在的字符是啥。”

#### **第三幕：搬砖工 `F` 干活**

进入 `F()`。

* **代码**：`if lookahead == 'id': match('id')`
* **人话**：`F` 看到当前确实是 `id`。
* **动作**：匹配成功！**把 `lookahead` 指针往后移一位**。
* **现状**：现在指针指向了 `+`。
* `F` 任务完成，返回（Return）。



#### **第四幕：经理 `T` 的后续 (`T'`)**

`F` 返回到了 `T` 函数里。`T` 紧接着调用 `T_prime()`。

* **文法回顾**：
* **代码逻辑**：`T'` 看了看当前的指针（现在是 `+`）。
* 它想要 `*`，但看到的是 `+`。
* **判定**：不匹配 `*`，所以走 （空产生式）。
* **动作**：什么都不做，直接 Return。


* `T` 函数执行完毕，返回给总经理 `E`。

> **此时状态总结**：第一个 `id` 已经被读走了，指针停在 `+` 上。总经理 `E` 的第一行代码 `T()` 刚执行完。

#### **第五幕：总经理 `E` 的关键决策 (`E'`)**

`E` 接着执行下一行代码：调用 `E_prime()`。

* **文法回顾**：
* **代码逻辑**：`E'` 看了看当前的指针（现在是 `+`）。
* **判定**：哇！正好是 `+`！进入 `if` 分支。
* **动作 1**：`match('+')`。消耗掉加号，**指针移向第二个 `id**`。
* **动作 2**：`T()`。再次呼叫部门经理 `T`，让他去处理加号后面的那个数。



#### **第六幕：历史重演**

* `T` 呼叫 `F`。
* `F` 看到第二个 `id`，消耗它（指针移向 `$`）。
* `F` 返回，`T` 呼叫 `T'`（没遇到 `*`，啥都不做）。
* `T` 返回给 `E'`。

#### **第七幕：收尾**

现在回到了 `E'` 函数里（处理加号的那个函数）。

* 代码最后一行是递归调用 `E_prime()`。
* **现状**：指针指向 `$`。
* 新的 `E'` 一看，既不是 `+` 也不是其他认识的，走 （空）。
* **层层返回**：`E'` 结束 -> `E` 结束 -> 整个程序结束。

**结果**：解析成功！

---

### 3. 代码与文法的“直译”关系

你看懂上面的流程后，再回看文法，会发现这简直就是“逐字翻译”：

| 文法符号 | 代码实现 |
| --- | --- |
| **左边的非终结符** () | 定义一个 **函数** (`def E():`) |
| **右边的非终结符** () | **调用** 那个函数 (`T()`) |
| **终结符** (`+`, `*`, `id`) | 检查并 **match** (`if token == '+': match...`) |
| **竖线** () | **if-else** 分支 |
| **空** () | **不做任何事** (或直接 return) |

---

### 4. 为什么会有“缺点”？

你提到的缺点里，最要命的是 **左递归 (Left Recursion)**。

假设文法是： （比如“一个列表”是由“一个列表”加“一项”组成的）。

**如果写成代码：**

```python
def A():
    A()      # 第一步就调用自己！
    match(alpha)

```

**后果**：
这就好比总经理说：“为了完成工作，我得先问问我自己。”
然后“过去的自己”又说：“为了完成工作，我得先问问我自己。”
...
**无限循环（Stack Overflow，栈溢出）**。

所以，递归下降分析器**绝对不能**处理左递归文法。必须先要把文法改写（这就解释了为什么你的图里会有  和  这种奇怪的东西，它们就是为了消除左递归而造出来的）。

### 总结

* **递归**：函数自己调自己（或者  这种间接环）。
* **下降**：从最大的概念（表达式）一步步向下细化到具体的字符。
* **本质**：就是把文法规则硬翻译成函数代码。
````



## 预测分析器 Predictive parsers

不需要回溯的递归下降分析器，可以用于一类称为 LL(1) 文法的文法

- 第一个 "L" 表示从左到右扫描输入
- 第二个 "L" 表示生成最左推导
- "1" 表示在每一步使用**一个**输入符号进行前瞻 lookahead 以做出分析

**注意！** 语法 G 是 LL(1) 的，当且仅当对于每一个 $A \to \alpha \mid \beta$：以下条件成立时：

1. $FIRST(\alpha) \cap FIRST(\beta) = \varnothing$
2. $\alpha$ 和 $\beta$ 中，最多只有一个可以推导出空串 $\epsilon$。
3. 如果 $\beta \to^* \epsilon$，那么 $FIRST(\alpha) \cap FOLLOW(A) = \varnothing$ （反之亦然）

------

对于我们前文一直使用的语法，他也是 LL(1) 的

首先，我们就需要构建预测分析表 predictive parsing table

### 1. 列出 FIRST 和 FOLLOW

**文法规则：**

$$\begin{aligned} E &\to T E' \\ E' &\to + T E' \mid \epsilon \\ T &\to F T' \\ T' &\to * F T' \mid \epsilon \\ F &\to ( E ) \mid \text{id} \end{aligned}$$

**FIRST 和 FOLLOW 集合表：**

| **Non-terminal** | **FIRST**            | **FOLLOW**          |
| ---------------- | -------------------- | ------------------- |
| **E**            | $\{ (, \text{id} \}$ | $\{ ), \$ \}$       |
| **E'**           | $\{ +, \epsilon \}$  | $\{ ), \$ \}$       |
| **T**            | $\{ (, \text{id} \}$ | $\{ +, ), \$ \}$    |
| **T'**           | $\{ *, \epsilon \}$  | $\{ +, ), \$ \}$    |
| **F**            | $\{ (, \text{id} \}$ | $\{ *, +, ), \$ \}$ |

------

### 2. 对于每个产生式 $A \to \alpha$

- 对于 $FIRST(\alpha)$ 中的每个终结符 a，那么将 $A \to \alpha$ 放入 $M[A, a]$
- 如果 $\epsilon$ 在 $FIRST(\alpha)$ 中，那么对于每个在 $FOLLOW(A)$ 中的 b 所对应的 $M[A, b]$，也将 $A \to \alpha$ 放入其中

如果两个不同的产生式试图进入同一个单元 $\to$ 冲突 $\to$ 不是 LL(1)

**填充逻辑详解：**

| **产生式**        | **判断逻辑**                                              | **动作**                  |
| ----------------- | --------------------------------------------------------- | ------------------------- |
| $E \to T E'$      | $FIRST(T E') = FIRST(T) = \{ (, \text{id} \}$             | 填入 **id** 和 **(** 列   |
| $E' \to + T E'$   | $FIRST(+ T E') = FIRST(+) = \{ + \}$                      | 填入 **+** 列             |
| $E' \to \epsilon$ | $\epsilon \in FIRST \to$ 用 $FOLLOW(E') = \{ ), \$ \}$    | 填入 **)** 和 **$** 列    |
| $T \to F T'$      | $FIRST(F T') = FIRST(F) = \{ (, \text{id} \}$             | 填入 **id** 和 **(** 列   |
| $T' \to * F T'$   | $FIRST(* F T') = \{ * \}$                                 | 填入 ***** 列             |
| $T' \to \epsilon$ | $\epsilon \in FIRST \to$ 用 $FOLLOW(T') = \{ +, ), \$ \}$ | 填入 **+, )** 和 **$** 列 |
| $F \to ( E )$     | $FIRST(( E )) = \{ ( \}$                                  | 填入 **(** 列             |
| $F \to \text{id}$ | $FIRST(\text{id}) = \{ \text{id} \}$                      | 填入 **id** 列            |

------

### 最终生成的预测分析表 (Predictive Parsing Table)

| **NON-TERMINAL** | **INPUT SYMBOL**  |                   |               |             |                   |                   |
| ---------------- | ----------------- | ----------------- | ------------- | ----------- | ----------------- | ----------------- |
|                  | **id**            | **+**             | *****         | **(**       | **)**             | **$**             |
| **E**            | $E \to TE'$       |                   |               | $E \to TE'$ |                   |                   |
| **E'**           |                   | $E' \to +TE'$     |               |             | $E' \to \epsilon$ | $E' \to \epsilon$ |
| **T**            | $T \to FT'$       |                   |               | $T \to FT'$ |                   |                   |
| **T'**           |                   | $T' \to \epsilon$ | $T' \to *FT'$ |             | $T' \to \epsilon$ | $T' \to \epsilon$ |
| **F**            | $F \to \text{id}$ |                   |               | $F \to (E)$ |                   |                   |









## 非递归预测分析器 Nonrecursive Predictive Parsing

非递归预测分析器可以通过显式维护一个栈来构建，而不是通过递归。

- **输入**：字符串 w (待解析的输入)、文法 G 的预测分析表 M
- **输出**：如果 $w \in L(G)$，输出其最左推导；否则，输出错误信息

### 构建规则

对于每个 $A \rightarrow \alpha$：

- **对于 $a$ 属于 $FIRST(\alpha)$：**
  - $M[A,a] = \alpha$
- **如果 $\epsilon$ 在 $FIRST(\alpha)$ 中：**
  - 对于 每个在 $FOLLOW(A)$ 中的 $b$， $M[A,b] = \alpha$
- **如果存在冲突**：不是 LL(1)

------

### 系统结构图 (Diagram Components)

*(图片中间是一个流程图，包含以下组件)*

- **Input (输入)**: 包含输入字符缓冲区 (例如 `a + b $`)
- **Stack (栈)**: 包含符号 (例如 `X, Y, Z, $`)
- **Predictive Parsing Program (预测分析程序)**: 核心控制逻辑，连接输入、栈和分析表
- **Parsing Table M (分析表 M)**: 提供给程序查询
- **Output (输出)**: 输出解析结果

------

### 解析过程跟踪表 (Trace Table)

以下是图片底部的详细解析过程表：

| **MATCHED**                               | **STACK**             | **INPUT**                                   | **ACTION**                         |
| ----------------------------------------- | --------------------- | ------------------------------------------- | ---------------------------------- |
|                                           | $E\$$                 | $\mathbf{id} + \mathbf{id} * \mathbf{id}\$$ | output $E \rightarrow T E'$        |
|                                           | $T E'\$$              | $\mathbf{id} + \mathbf{id} * \mathbf{id}\$$ | output $T \rightarrow F T'$        |
|                                           | $F T' E'\$$           | $\mathbf{id} + \mathbf{id} * \mathbf{id}\$$ | output $F \rightarrow \mathbf{id}$ |
| $\mathbf{id}$                             | $T' E'\$$             | $+ \mathbf{id} * \mathbf{id}\$$             | match $\mathbf{id}$                |
| $\mathbf{id}$                             | $E'\$$                | $+ \mathbf{id} * \mathbf{id}\$$             | output $T' \rightarrow \epsilon$   |
| $\mathbf{id}$                             | $+ T E'\$$            | $+ \mathbf{id} * \mathbf{id}\$$             | output $E' \rightarrow + T E'$     |
| $\mathbf{id} +$                           | $T E'\$$              | $\mathbf{id} * \mathbf{id}\$$               | match $+$                          |
| $\mathbf{id} +$                           | $F T' E'\$$           | $\mathbf{id} * \mathbf{id}\$$               | output $T \rightarrow F T'$        |
| $\mathbf{id} +$                           | $\mathbf{id} T' E'\$$ | $\mathbf{id} * \mathbf{id}\$$               | output $F \rightarrow \mathbf{id}$ |
| $\mathbf{id} + \mathbf{id}$               | $T' E'\$$             | $* \mathbf{id}\$$                           | match $\mathbf{id}$                |
| $\mathbf{id} + \mathbf{id}$               | $* F T' E'\$$         | $* \mathbf{id}\$$                           | output $T' \rightarrow * F T'$     |
| $\mathbf{id} + \mathbf{id} *$             | $F T' E'\$$           | $\mathbf{id}\$$                             | match $*$                          |
| $\mathbf{id} + \mathbf{id} *$             | $\mathbf{id} T' E'\$$ | $\mathbf{id}\$$                             | output $F \rightarrow \mathbf{id}$ |
| $\mathbf{id} + \mathbf{id} * \mathbf{id}$ | $T' E'\$$             | $\$$                                        | match $\mathbf{id}$                |
| $\mathbf{id} + \mathbf{id} * \mathbf{id}$ | $E'\$$                | $\$$                                        | output $T' \rightarrow \epsilon$   |
| $\mathbf{id} + \mathbf{id} * \mathbf{id}$ | $\$$                  | $\$$                                        | output $E' \rightarrow \epsilon$   |

------

## 预测分析中的错误恢复策略

**恐慌模式 Panic-mode:** 恐慌模式错误恢复基于在输入中跳过符号，直到出现一个在选定的同步标记集中的标记。其有效性取决于同步集的选择。这些集应该被选择，以便解析器能够快速从实践中可能出现的错误中恢复。

- 简而言之，我们可以将其视为跳转到 FOLLOW

------

**短语级：插入/修正标记 Phrase-level: Insert/fix tokens** 通过在预测分析表中填写空白条目，使用指向错误例程的指针来实现。 - 这些例程可以改变、插入或删除输入中的符号，并发出适当错误消息。它们也可以从栈中弹出。

- 简而言之，可以看作是执行插入和修正标记 - 确保没有无限循环非常重要

------

**错误产生式 Error productions:**

- 为常见情况添加规则