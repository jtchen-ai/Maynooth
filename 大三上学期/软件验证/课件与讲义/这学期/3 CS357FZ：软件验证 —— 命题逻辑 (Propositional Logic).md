

# 3 CS357FZ：软件验证 —— 命题逻辑 (Propositional Logic)



**讲师信息**

- **讲师**: Mahwish Kundi
- **邮箱**: MAHWISH.KUNDI@MU.IE
- **所属机构**: 爱尔兰国立梅努斯大学 (Maynooth University) / 福州大学

------



## 第一章：引言与回顾 (Introduction and Recap)





### 1.1 上节回顾



在深入探讨命题逻辑之前，我们先回顾一下上一讲的要点：

- **形式逻辑 (Formal Logic)**
- **证明系统 (Proof System)**
- **程序推理 (Programming Reasoning)**
- **自动化工具 (Automated Tools)**



### 1.2 什么是逻辑？



逻辑是研究有效推理和思维规则的学科。

- 它被广泛应用于数学、计算机科学和哲学中，用于证明正确性。
- 逻辑构成了软件验证中形式化方法的基础。

**示例对比**：

- **命题逻辑 (Propositional Logic)**：例如 $R$ 代表“下雨了”，$W$ 代表“地面湿了”。
- **谓词逻辑 (Predicate Logic)**：例如 $\forall x(Bird(x)\rightarrow CanFly(x))$ （所有鸟都会飞）。

------



## 第二章：逻辑学简史 (History of Logics)





### 2.1 古代逻辑 (公元前 400 - 300 年)



- **古希腊逻辑 (Ancient Greek Logic)**：发展了三段论逻辑 (syllogistic logic)。
- **亚里士多德 (Aristotle, 公元前 335 年)**：通常被认为是西方逻辑的创始人。
- **麦达谛提·乔达摩 (Medhatithi Gautama, 公元前 6 世纪)**：在印度独立开启了形式逻辑的研究。
- 其他重要人物包括柏拉图 (Plato) 和苏格拉底 (Socrates)。



### 2.2 中世纪至近代逻辑 (公元前 400 - 公元 1800 年)



- **中世纪逻辑 (500 AD - 1500 AD)**：早期基督教和伊斯兰逻辑学家（如阿维罗伊 Averroes）做出了贡献。
- **早期现代逻辑 (1500 AD - 1800 AD)**：文艺复兴时期复兴了亚里士多德的著作，逻辑学得以复苏。
- **17-18 世纪**：笛卡尔 (Descartes) 和康德 (Kant) 将逻辑纳入了更广泛的哲学探索中。斯多葛学派 (Stoics) 也是这一历史脉络中的一部分。



### 2.3 现代计算逻辑的奠基 (1936年)



- **阿兰·图灵 (Alan Turing)**：提出了通用图灵机 (Universal Turing Machine)，定义了计算模型。
- **阿隆佐·邱奇 (Alonzo Church)**：引入了 $\lambda$ 演算 (Lambda Calculus) 来形式化可计算性。
- **埃米尔·波斯特 (Emil Post)**：开发了等价的波斯特机 (Post machine) 计算模型。
- **斯蒂芬·克莱尼 (Stephen Kleene)**：证明了图灵机和 $\lambda$ 演算的等价性，塑造了可计算性理论。

------



## 第三章：命题逻辑基础 (Propositional Logic Fundamentals)





### 3.1 定义



命题逻辑（也称为命题演算或语句逻辑）处理命题及其相互关系。

- 它是现代逻辑的基础概念。
- 在命题逻辑中，我们使用变量来表示命题，例如 $P, Q, R$。

**示例**：

- $p =$ "都柏林是爱尔兰的首都"。
- $q =$ "今天在下雨"。
- $p \wedge q =$ "都柏林是爱尔兰的首都 **且** 今天在下雨"。



### 3.2 命题的类型 (Types of Propositions)



命题主要分为两类：**原子命题**和**复合命题**。



#### 3.2.1 原子命题 (Atomic Propositions)



- 由单个命题（简单语句）组成。
- 每个原子命题可以被赋值为真 (True) 或假 (False)。
- **示例**：
  - $2+3=4$
  - 今天是星期四
  - $7>3$
  - 巴黎是法国的首都
  - $10-4=6$
  - 太阳从东方升起



#### 3.2.2 复合命题 (Compound Propositions)



- 复合命题（或分子命题）由两个或多个原子命题组成。
- 使用逻辑连接词（AND, OR, NOT）。
- **示例**：
  - "草是绿的" **或** "今天很热"。
  - "今天是周日 **且** 图书馆关门了"。
  - "咖啡是热的 **且** 杯子是满的"。



#### 3.2.3 非命题语句 (Non-Propositions)



非命题通常缺乏确定的真值（即无法分类为真或假）。

- **疑问句**："现在几点了？"
- **命令句**："关上门。"
- **感叹句**："哇，太棒了！"
- **请求句**："请把盐递给我。"

------



## 第四章：符号表示与应用 (Symbolic Representation & Applications)





### 4.1 符号与连接词



下表展示了常用的逻辑连接词及其符号：

| **连接词 (Connective)**    | **含义 (Meaning)**            | **符号 (Symbol)** | **别称 (Called)**     |
| -------------------------- | ----------------------------- | ----------------- | --------------------- |
| **否定 (Negation)**        | not (非)                      | $\sim$ 或 $\neg$  | Tilde (波浪号)        |
| **合取 (Conjunction)**     | and (且)                      | $\wedge$          | Hat (帽子)            |
| **析取 (Disjunction)**     | or (或)                       | $\vee$            | Vel                   |
| **条件 (Conditional)**     | if...then... (如果...那么...) | $\rightarrow$     | Arrow (箭头)          |
| **双条件 (Biconditional)** | if and only if (当且仅当)     | $\leftrightarrow$ | Double arrow (双箭头) |



### 4.2 语句翻译示例



将英语语句转化为符号表示：

设 $p$: 天气很热，$q$: 天气晴朗。

| **句子**             | **符号表示**           |
| -------------------- | ---------------------- |
| 天气不热。           | $\sim p$               |
| 天气热且晴朗。       | $p \wedge q$           |
| 天气热或晴朗。       | $p \vee q$             |
| 天气不热但是晴朗。   | $\sim p \wedge q$      |
| 天气既不热也不晴朗。 | $\sim p \wedge \sim q$ |



### 4.3 命题逻辑的应用



1. **数字电路 (Digital Circuits)**：命题逻辑构成了数字电路设计和逻辑门的基础。
2. **形式验证 (Formal Verification)**：利用命题逻辑从数学上证明硬件和软件系统的行为正确。例如：定义行为 $\rightarrow$ 覆盖所有输入 $\rightarrow$ 证明设计。
3. **人工智能 (Artificial Intelligence)**：为AI中的推理和决策提供框架。

------



## 第五章：命题逻辑的基本属性 (Basic Properties)



命题逻辑包含以下基本属性：

1. 逻辑连接词 (Logical Connectives)
2. 真值表 (Truth Tables)
3. 重言式/永真式 (Tautologies)
4. 矛盾式/永假式 (Contradictions)



### 5.1 逻辑连接词详解



五种最常用的逻辑连接词是：合取、析取、蕴涵、等价和否定。



#### 5.1.1 否定 (Negation, $\sim p$)



- 否定是一个真值函数算子，它将命题的真值从假变为真，或从真变为假。
- 若 $p$ 为真，则 $\sim p$ 为假；若 $p$ 为假，则 $\sim p$ 为真。

真值表 - 否定：

| $P$ | $\sim P$ |

| :--- | :--- |

| T | F |

| F | T |



#### 5.1.2 合取 (Conjunction, $p \wedge q$)



- 表示 "p 且 q"。
- 仅当 $p$ 和 $q$ **都为真**时，$p \wedge q$ 才为真。
- 如果 $p$ 或 $q$ 中有一个为假，或两者都为假，则结果为假。

真值表 - 合取：

| $P$ | $q$ | $p \wedge q$ |

| :--- | :--- | :--- |

| T | T | T |

| T | F | F |

| F | T | F |

| F | F | F |



#### 5.1.3 析取 (Disjunction, $p \vee q$)



- 表示 "p 或 q"。
- 只要 $p$ 或 $q$ 中**至少有一个为真**，$p \vee q$ 就为真。
- 仅当 $p$ 和 $q$ **都为假**时，结果才为假。

真值表 - 析取：

| $P$ | $q$ | $p \vee q$ |

| :--- | :--- | :--- |

| T | T | T |

| T | F | T |

| F | T | T |

| F | F | F |



#### 5.1.4 蕴涵 (Implication, $p \rightarrow q$)



- 表示 "如果 p，那么 q"。其中 $p$ 称为前件 (antecedent)，$q$ 称为后件 (consequent)。
- **仅当 $p$ 为真且 $q$ 为假时**，$p \rightarrow q$ 为假。
- 在所有其他情况下，$p \rightarrow q$ 均为真。

真值表 - 蕴涵：

| $p$ | $q$ | $p \rightarrow q$ |

| :--- | :--- | :--- |

| T | T | T |

| T | F | F |

| F | T | T |

| F | F | T |



#### 5.1.5 等价 (Equivalence, $p \leftrightarrow q$)



- 也称为双条件 (biconditional)，表示 "当且仅当" (iff)。
- 如果两个命题具有相同的真值，则称它们逻辑等价。
- 当 $p$ 和 $q$ **同真或同假**时，$p \leftrightarrow q$ 为真。
- 若一真一假，则为假。
- *注意*：这并不意味着 $p$ 等于 $q$，因为它们代表两个不同的语句。

真值表 - 等价：

| $p$ | $q$ | $p \leftrightarrow q$ |

| :--- | :--- | :--- |

| T | T | T |

| T | F | F |

| F | T | F |

| F | F | T |

------



## 第六章：高级属性 (Advanced Properties)





### 6.1 逻辑等价的验证



通过真值表可以证明两个语句形式是否逻辑等价。

示例：证明 $p \leftrightarrow q \equiv (p \rightarrow q) \wedge (q \rightarrow p)$。

从真值表可以看出，两者的真值结果在每一行都相同，因此等价成立。



### 6.2 重言式 (Tautology)



- 重言式是一个在所有可能的解释下都为真的逻辑公式。
- 它是"不可能为假"的语句。
- **示例**：$(p \rightarrow q) \leftrightarrow (\sim q \rightarrow \sim p)$ 是一个重言式。

**常见重言式列表**：

- **双重否定律 (Double negation)**: $\neg(\neg P) \leftrightarrow P$
- **德摩根定律 (DeMorgan's Law)**: $\neg(P \vee Q) \leftrightarrow (\neg P \wedge \neg Q)$
- **德摩根定律 (DeMorgan's Law)**: $\neg(P \wedge Q) \leftrightarrow (\neg P \vee \neg Q)$
- **逆否命题 (Contrapositive)**: $(P \rightarrow Q) \leftrightarrow (\neg Q \rightarrow \neg P)$
- **假言推理 (Modus ponens)**: $[P \wedge (P \rightarrow Q)] \rightarrow Q$
- **拒取式推理 (Modus tollens)**: $[\neg Q \wedge (P \rightarrow Q)] \rightarrow \neg P$



### 6.3 矛盾式 (Contradiction)



- 矛盾式是重言式的对立面，即一个"永远为假"的公式。
- **示例**：$p \wedge \sim p$。

真值表 - 矛盾式：

| $P$ | $\sim p$ | $p \wedge \sim p$ |

| :--- | :--- | :--- |

| T | F | F |

| F | T | F |

------



## 第七章：命题逻辑的局限性与解决方案 (Limitations & Solutions)



尽管命题逻辑 (PL) 很强大，但它存在一些局限性。



### 7.1 表达能力的局限 (Expressive Limitations)



- **缺乏内部结构**：例如 "John loves Mary"，在 PL 中无法分析其主谓宾结构。
- **无法表达量化**：例如 "所有人类都是会死的" (All humans are mortal) 无法在 PL 中表达。



### 7.2 语句缺乏特异性 (Lack of Specificity)



- **表示的歧义性**："John loves Mary" 和 "Mary loves John" 在 PL 中可能只被视为两个不同的变量，无法体现其关系。
- **依赖语境**：例如 "正在下雨" 在 PL 中缺乏关于时间和地点的信息。



### 7.3 可扩展性问题 (Scalability Issues)



- **处理复杂信息的困难**：例如，编码一局国际象棋的规则在 PL 中需要成千上万个命题。
- **计算的指数增长**：如果有 10 个变量，真值表需要检查 $2^{10} = 1024$ 行。



### 7.4 解决方案



为了解决上述局限性，引入了以下方法和技术：

- **谓词逻辑 (Predicate Logic / First-Order Logic)**：引入了量词 (Quantifiers)、变量 (Variables) 和谓词 (Predicates)。
- **算法改进与自动推理**：包括 SAT 求解器 (SAT Solvers)、定理证明器 (Theorem Provers) 和模型检测 (Model Checking)。