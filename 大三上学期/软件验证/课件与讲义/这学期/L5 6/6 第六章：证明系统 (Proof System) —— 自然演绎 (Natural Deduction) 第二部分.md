

# 6 第六章：证明系统 (Proof System) —— 自然演绎 (Natural Deduction) 第二部分



**讲师信息**

- **讲师**: Mahwish Kundi
- **邮箱**: MAHWISH.KUNDI@MU.IE
- **学校**: 爱尔兰梅努斯大学 (Maynooth University) / 福州大学

------



## 1. 课程大纲 (Lecture Outline)



本章我们将深入探讨以下主题：

- **自然演绎 (Natural Deduction)**
  - 规则详解 (Rules)
  - Fitch 风格 (Fitch style)
- **相继式演算 (Sequent Calculus)**

------



## 2. 自然演绎规则回顾 (Recap - Natural Deduction Rules)



在上一章中，我们介绍了自然演绎的基本构建模块。每一个规则都提供了在证明中构建或拆解逻辑论证的方法。



### 2.1 逻辑连接词



我们需要掌握以下核心连接词的规则：

- **合取 (Conjunction, $\wedge$)**
- **析取 (Disjunction, $\vee$)**
- **蕴涵 (Implication, $\rightarrow$)**
- **双条件 (Biconditional, $\leftrightarrow$)**
- **假 (False, $\perp$)**
- **否定 (Negation, $\neg$)**



### 2.2 引入与消去规则 (Introduction & Elimination)



- **引入规则 (Introduction rules)**: 用于在证明中引入一个新的逻辑连接词（如 $\wedge, \vee, \rightarrow$）。它通常是从假设构建陈述，为证明奠定基础。
- **消去规则 (Elimination rules)**: 用于使用或拆解一个已经存在的连接词。其目的是简化复杂的逻辑以得出核心结论。

------



## 3. 蕴涵与双条件规则 (Implication & Biconditional Rules)





### 3.1 蕴涵 (Implication, $\rightarrow$)



**蕴涵引入 ($\rightarrow I$):**

- **定义**: 允许我们从假设中推导出蕴涵关系。
- **逻辑**: 如果假设 A 能推导出 B，则得出 $A \rightarrow B$（即如果 A 为真，B 必然为真）。这是一个引入规则。

> **图示：蕴涵引入规则结构**
>
> Plaintext
>
> ```
>      [A]  <-- 假设
>       .
>       .
>       B
>    ------- (→I)
>     A → B
> ```

**蕴涵消去 ($\rightarrow E$):**

- **定义**: 允许我们将蕴涵应用到其前件（antecedent）上以推导出后件（consequent）。
- **逻辑**: 从 $A \rightarrow B$ 和 A 中推导出 B。这是一个消去规则。

> **图示：蕴涵消去规则结构**
>
> Plaintext
>
> ```
>    A      A → B
>  ---------------- (→E)
>         B
> ```

**详细案例解析**:

- **引入规则示例**: 假设“天气冷” (A)，我们可以得出“我会穿外套” (B)。因此结论是：“如果天气冷，我就会穿外套” ($A \rightarrow B$)。
- **消去规则示例**: 如果我们知道“如果下雨，我会待在室内” ($A \rightarrow B$) 为真，且“正在下雨” (A) 为真，则得出结论“我会待在室内” (B)。



### 3.2 双条件 (Biconditional, $\leftrightarrow$)



**双条件引入 ($\leftrightarrow I$):**

- 允许我们在两个方向的蕴涵都成立时推导出双条件关系。
- **规则**: 当 $A \rightarrow B$ 和 $B \rightarrow A$ 都为真时，推导出 $A \leftrightarrow B$。

> **图示：双条件引入规则结构**
>
> Plaintext
>
> ```
>   A → B     B → A
>  ------------------ (↔I)
>       A ↔ B
> ```

**双条件消去 ($\leftrightarrow E$):**

- 将双条件拆解为原本的任意一个蕴涵关系。
- 如果双向蕴涵都为真，你可以得出 A 和 B 是等价的。

| **前提**              | **结论**          | **规则**             |
| --------------------- | ----------------- | -------------------- |
| $A \leftrightarrow B$ | $A \rightarrow B$ | $\leftrightarrow E1$ |
| $A \leftrightarrow B$ | $B \rightarrow A$ | $\leftrightarrow E2$ |

------



## 4. 否定与“假” (Negation & False)





### 4.1 否定 (Negation, $\neg$)



**否定引入 ($\neg I$):**

- 通过显示“假设反面会导致矛盾”来推导出否定。
- **规则**: 如果假设 A 导致了矛盾 ($\perp$)，则推导出 $\neg A$。这是一个引入规则。

> **图示：否定引入规则结构**
>
> Plaintext
>
> ```
>     [A]
>      .
>      .
>      ⊥
>    ----- (¬I)
>     ¬A
> ```

**否定消去 ($\neg E$):**

- 如果 A 和 $\neg A$ 同时为真，则推导出矛盾 $\perp$。允许我们从矛盾中得出任何结论。

> **图示：否定消去规则结构**
>
> Plaintext
>
> ```
>     A     ¬A
>    --------- (¬E)
>        ⊥
> ```



### 4.2 假 (False, $\perp$)



在经典逻辑中，“假” ($\perp$, False) 代表一个直接的矛盾，是永远无法为真的事物。

> **概念辨析**: "Ex Falso Quodlibet" (拉丁语)
>
> - Ex = From (来自)
> - Falso = Falsehood (谬误/假)
> - Quodlibet = Whatever/Anything (任何事物)
> - **含义**: 从矛盾中可以推导出任何结论。

**假引入 ($\perp I$):**

- 没有直接引入 $\perp$ 的规则。
- $\perp$ 只能在从已知前提推导出矛盾时被引入。即如果我们同时拥有 P 和 $\neg P$，这就是一个矛盾，可以使用否定消去 ($\neg E$) 来引入 $\perp$。

**假消去 ($\perp E$):**

- 从“假” ($\perp$) 中，可以得出任何陈述 Q。

> **图示：假消去规则结构**
>
> Plaintext
>
> ```
>      ⊥
>    ----- (⊥E / Ex Falso)
>      Q
> ```



### 4.3 假 ($\perp$) vs 否定 ($\neg$) 的区别



- **False ($\perp$)**: 是一个特定的常量，总是表示矛盾。它意味着矛盾已经发生了。
- **Negation ($\neg P$)**: 意味着“P 导致矛盾” (即 $P \vdash \perp$)。如果你假设 P 并推导出 $\perp$，那么结论就是 $\neg P$。即：
  - $\perp$: 矛盾发生了。
  - $\neg P$: 如果 P 发生，会导致矛盾。

------



## 5. 谓词逻辑中的量词规则 (Predicate Logic Quantifiers)



自然演绎将命题逻辑扩展到包含量词和变量的谓词逻辑。



### 5.1 全称量词 (Universal Quantifier, $\forall$)



- **全称特指/例化 (Universal Instantiation, UI)**:
  - 如果某事对所有皆为真，那么它对任何特定个体也为真。
  - 从 $\forall x P(x)$ 推导出 $P(a)$（a 为任意特定元素）。
  - *例子*: $\forall x Loves(x, IceCream) \rightarrow Loves(John, IceCream)$。
- **全称泛化 (Universal Generalization, UG)**:
  - 如果一个陈述对任意事物为真，那么它对一切事物为真。
  - 从 $P(a)$（a 是任意的）推导出 $\forall x P(x)$。
  - *例子*: 如果 a 是任意的且证明了 Even(a)，则推断 $\forall x Even(x)$。



### 5.2 存在量词 (Existential Quantifier, $\exists$)



- **存在特指/例化 (Existential Instantiation, EI)**:
  - 表明陈述对变量的某些值是真实的。
  - 从 $\exists x P(x)$ 引入一个新的符号 a，使得 $P(a)$ 成立。
  - *例子*: $\exists x Cat(x) \Rightarrow$ 假设 $Cat(a)$ 对于某些 a 成立。
- **存在泛化 (Existential Generalization, EG)**:
  - 引入一个新的符号（常量）来表示它。
  - 从 $P(a)$ 推导出 $\exists x P(x)$。
  - *例子*: $Loves(John, Pizza) \Rightarrow \exists x Loves(John, x)$。

------



## 6. Fitch 风格证明 (Fitch-Style Proofs)



Fitch 风格是一种推理方法，其中结论清晰地从陈述的前提中得出。

- **特点**:
  - 强调在得出结论前清晰地陈述所有假设。
  - 注重使论证结构化、循序渐进且易于理解。
  - 有效使用 Fitch 风格需要明确的前提和清晰定义的证明目标。



### 6.1 Fitch 证明示例





#### 示例 1: 蕴涵消去 (Modus Ponens)



**求证**: 从 $P \rightarrow Q$ 和 $P$ 证明 $Q$。

| **步骤** | **表达式**        | **说明**                         |
| -------- | ----------------- | -------------------------------- |
| 1.       | $P \rightarrow Q$ | 前提 (Premise)                   |
| 2.       | $P$               | 前提 (Premise)                   |
| 3.       | $Q$               | $\rightarrow$ 消去 (引用行 1, 2) |



#### 示例 2: 析取引入



**求证**: 从 $P$ 证明 $P \vee Q$。

| **步骤** | **表达式** | **说明**               |
| -------- | ---------- | ---------------------- |
| 1.       | $P$        | 前提                   |
| 2.       | $P \vee Q$ | $\vee$ 引入 (引用行 1) |

*注: 如果 P 为真，即使不知道 Q，我们也能推断 $*
$$
P \vee Q
$$
*$。*



#### 示例 3: 结合律证明



**求证**: $A \wedge (B \wedge C) \vdash (A \wedge B) \wedge C$。

| **步骤** | **表达式**              | **说明**                        |
| -------- | ----------------------- | ------------------------------- |
| 1.       | $A \wedge (B \wedge C)$ | 初始前提                        |
| 2.       | $A$                     | $\wedge$ 消去 (行 1) - 提取 A   |
| 3.       | $B \wedge C$            | $\wedge$ 消去 (行 1) - 提取 B^C |
| 4.       | $B$                     | $\wedge$ 消去 (行 3) - 提取 B   |
| 5.       | $C$                     | $\wedge$ 消去 (行 3) - 提取 C   |
| 6.       | $A \wedge B$            | $\wedge$ 引入 (行 2, 4)         |
| 7.       | $(A \wedge B) \wedge C$ | $\wedge$ 引入 (行 6, 5)         |



#### 示例 4: 复杂的蕴涵证明



**求证**: $p \wedge q \Rightarrow r \vdash p \Rightarrow (q \Rightarrow r)$。

| **步骤** | **表达式**                        | **说明**                                    |
| -------- | --------------------------------- | ------------------------------------------- |
| 1.       | $p \wedge q \Rightarrow r$        | 前提 (Premise)                              |
| 2.       | $p$                               | 假设 (Assumption)                           |
| 3.       | $q$                               | 假设 (Assumption)                           |
| 4.       | $p \wedge q$                      | $\wedge$ 引入 (行 2, 3)                     |
| 5.       | $r$                               | $\rightarrow$ 消去 (Modus Ponens, 行 4, 1)  |
| 6.       | $q \Rightarrow r$                 | $\rightarrow$ 引入 (行 3-5) - 解除 q 的假设 |
| 7.       | $p \Rightarrow (q \Rightarrow r)$ | $\rightarrow$ 引入 (行 2-6) - 解除 p 的假设 |



#### 示例 5: 矛盾证明 (Ex Falso)



命题: “如果 Ali 在巴黎且不在巴黎，那么月亮是用奶酪做的”。

这展示了矛盾如何导致任何结论。

| **步骤** | **表达式**                                | **说明**              |
| -------- | ----------------------------------------- | --------------------- |
| 1.       | Ali in Paris $\wedge$ $\neg$ Ali in Paris | 前提 (矛盾的假设)     |
| 2.       | Ali in Paris                              | $\wedge$ 消去 (行 1)  |
| 3.       | $\neg$ Ali in Paris                       | $\wedge$ 消去 (行 1)  |
| 4.       | $\perp$                                   | $\neg$ 消去 (行 2, 3) |
| 5.       | Moon is cheese                            | $\perp$ 消去 (行 4)   |



#### 示例 6: 包含量词的 Fitch 证明



前提: $\forall x(Cat(x) \rightarrow Animal(x))$, $\exists x Cat(x)$

求证: $\exists x Animal(x)$

| **步骤** | **表达式**                                | **说明**                     |
| -------- | ----------------------------------------- | ---------------------------- |
| 1.       | $\forall x(Cat(x) \rightarrow Animal(x))$ | 前提                         |
| 2.       | $\exists x Cat(x)$                        | 前提                         |
| 3.       | 假设 $Cat(a)$                             | $\exists$ 消去 (行 2)        |
| 4.       | $Cat(a) \rightarrow Animal(a)$            | $\forall$ 消去 (行 1)        |
| 5.       | $Animal(a)$                               | $\rightarrow$ 消去 (行 3, 4) |
| 6.       | $\exists x Animal(x)$                     | $\exists$ 引入 (行 5)        |



### 6.2 Fitch 证明的局限性



- **依赖前提**: 结论仅在前提为真时才保证为真。
- **逻辑有效性**: Fitch 风格确保结论在逻辑上遵循前提，但如果前提在现实中是假的或不充分的，结论可能不是事实真理。
- **不确定情况**: 有时前提没有提供足够的信息来得出结论（例如从 $A \wedge B$ 推导 $\neg C$），此时无法得出结论。

------



## 7. 相继式演算 (Sequent Calculus)





### 7.1 定义与历史



相继式演算是 Gerhard Gentzen (1934年) 引入的一种形式证明系统，用于以结构化、基于规则的方式表示逻辑推导。

> 图示说明:
>
> PPT 中展示了一张 Gerhard Gentzen 的历史照片。他是一位戴着帽子、身穿大衣、系着领带的男士，面部轮廓分明，神情严肃，侧脸看向左方。



### 7.2 结构



一个相继式通常具有以下形式：



$$\Gamma \vdash \Delta$$

- **$\Gamma$ (Gamma)**: 一组假设（前提）的集合或序列。
- **$\Delta$ (Delta)**: 一组结论（目标）的集合或序列。
- **$\vdash$ (Yields/Entails)**: 用于分隔前提与结论。



### 7.3 为什么要使用相继式演算？



- **结构化推理**: 提供推理的清晰全局视图，展示前提如何导致结论。
- **可靠性与完备性**: 确保只推导出真实的陈述。
- **自动化与证明检查**: 通过简单的基于规则的推理，构成了自动定理证明器和证明助手的基础。
- **规则的对称性**: 每个逻辑算子都有左侧和右侧规则，保持假设与结论之间的平衡，便于模块化推理。



### 7.4 规则示例



| **规则类型**             | **示例规则**                                                 | **含义**               |
| ------------------------ | ------------------------------------------------------------ | ---------------------- |
| **同一性 (Identity)**    | $A \vdash A$                                                 | 任何公式都蕴涵其自身。 |
| **弱化 (Weakening)**     | 从 $\Gamma \vdash \Delta$ 推导 $\Gamma, A \vdash \Delta$     | 增加额外的假设。       |
| **合取 ($\wedge$)**      | 左侧规则: 从 $A, B, \Gamma \vdash \Delta$ 推导 $A \wedge B, \Gamma \vdash \Delta$ | 在左侧拆解合取。       |
| **蕴涵 ($\rightarrow$)** | 右侧规则: 从 $A, \Gamma \vdash B$ 推导 $\Gamma \vdash A \rightarrow B$ | 在右侧构建蕴涵。       |
| **否定 ($\neg$)**        | 从 $\Gamma \vdash A$ 推导 $\neg A, \Gamma \vdash$            | 处理否定。             |



### 7.5 证明示例



考虑相继式：$P, Q \vdash P$

- 从假设 P 和 Q，我们可以得出 P。
- 由于 P 已经在左侧（假设中），我们可以直接根据**同一性规则**推断它 ($P \vdash P$)。
- 增加更多的假设（如 Q）不改变有效性，因此 $P, Q \vdash P$ 是有效的。P 逻辑上遵循 P 和 Q。

------



## 8. 证明助手 (Proof Assistant)





### 8.1 什么是证明助手？



证明助手是一种软件工具，帮助用户以数学精度构建、验证和检查逻辑证明。

- 它辅助证明、软件和数学定理的形式化验证。
- 用户使用形式语言编写证明。
- 系统使用底层逻辑引擎自动检查其正确性。
- **常见例子**: Coq, Isabelle/HOL, Lean。



### 8.2 证明系统 vs 证明助手



| **证明系统 (Proof System)**                  | **证明助手 (Proof Assistant)**         |
| -------------------------------------------- | -------------------------------------- |
| 定义构建有效证明的逻辑规则的形式框架。       | 帮助用户自动构建和验证证明的软件工具。 |
| 使用逻辑结构和推理规则描述推理如何工作。     | 使用证明系统来检查证明是否正确。       |
| 它是逻辑的理论或规则手册。                   | 它是应用这些规则的实用工具。           |
| **例子**: 自然演绎, 相继式演算, 希尔伯特系统 | **例子**: Coq, Isabelle, Lean          |