---
tags:
  - CS357
---
# 重点
## SATISFIABILITY & VALIDITY EQUISATISFIABLE
### Satisfiability & validity

![[CS357Lec4——Formal Proof in Logic#satisfiable & valid & unsatisfiable]]

### Equisatisfiable
当我们说两个公式 X 和 Y 是等价可满足的（Equisatisfiable），这意味着 X 可满足当且仅当 Y 也可满足。换句话说，这两个公式在可满足性方面是相等的，但这并不意味着它们在所有情况下都具有相同的真值。
**等价可满足与等价性的区别：**
1. **等价可满足**：仅指两个公式在可满足性方面是相同的。即如果存在某种解释使得 X 为真，则必然存在某种解释（可能是相同的，也可能是不同的）使得 Y 也为真，反之亦然。
2. **等价性**：更强的概念，要求在所有可能的解释下，两个公式 X 和 Y 的真值必须完全相同。
**示例：**
对于公式 X = a ∨ b 和公式 Y = a ∨ c ∧ b ∨ ¬c：
- 在模型 M = {a ↦ 1, b ↦ 0, c ↦ 0} 下，两个公式都是可满足的。
- 因此，X 和 Y 是等价可满足的，但它们并不等价。这是因为它们在不同的解释下可能有不同的真值。

## \*3 NORMAL FORMS NNF,CNF,DNF and conversions
### NNF
**否定范式（Negation Normal Form, NNF）**：在这种形式中，否定运算符（¬）只应用于原子命题（即基本的命题变量，Atomic Proposition）。也就是说，否定运算符不会出现在更复杂的表达式（如整个子句或更大的公式）之前。例如，¬p 或 ¬q 是 NNF，但 ¬(p ∧ q) 则不是。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107211236.png)

### CNF
**合取范式（Conjunctive Normal Form, CNF）**：这种形式的公式是多个子句的合取（逻辑与，∧）组合，每个子句是一些文字的析取（逻辑或，∨）。"文字"是指原子命题或其否定。例如，(p ∨ ¬q) ∧ (r ∨ s) 是 CNF。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107211418.png)

### DNF
**析取范式（Disjunctive Normal Form, DNF）**：这种形式的公式是多个子句的析取（逻辑或，∨）组合，每个子句是一些文字的合取（逻辑与，∧）。例如，(p ∧ ¬q) ∨ (r ∧ s) 是 DNF。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107211519.png)

### 用处
CNF（合取范式）、DNF（析取范式）和NNF（否定范式）是软件验证中重要的逻辑表示形式。它们在自动定理证明、模型检查和SAT求解等领域具有重要作用。下面是它们各自的用途及示例的中文解释：
1. **CNF（合取范式）**：
    - 用途：在自动定理证明、模型检查和SAT求解中使用。
    - 示例：通过将一个性质表达为CNF公式并使用SAT求解器来验证这个性质。
2. **DNF（析取范式）**：
    - 用途：用于分析软件系统中的条件和约束。
    - 示例：将访问控制规则表达为DNF公式，以便清晰地理解。
3. **NNF（否定范式）**：
    - 用途：通过标准化否定来简化公式，帮助进行推理。
    - 示例：将复杂的公式转换为NNF，以便更容易地进行分析和验证。
这些范式使得分析、推理和验证变得更加高效，从而确保软件系统的正确性。使用这些范式可以帮助软件开发人员和工程师更好地理解和检查软件系统中的逻辑性质，确保软件的稳定性和可靠性。

## \*SAT SOLVER
SAT求解器可以读取Dimacs格式的CNF公式，并为您的理论找到一个模型
一个SAT求解器可以确定布尔可满足性问题。换句话说，它可以说“是/否”。
  
SAT求解器（SAT Solver）是一种用来解决困难问题的技术。以下是使用SAT求解器解决问题的步骤及其应用领域的中文解释：
1. **将问题转化为命题逻辑**：
    - 首先，需要将你的问题转换成命题逻辑的形式。这意味着你需要将问题描述为一系列的逻辑表达式。
2. **使用SAT求解器找到模型**：
    - 接下来，使用SAT求解器来寻找这些公式的一个模型。如果找到了一个满足所有公式的变量赋值，那么这个问题就被解决了。
3. **将模型解释回问题领域**：
    - 最后，将SAT求解器找到的模型转化回原问题的领域，从而得到问题的解答。

Most of the problems you have seen so far are in P.
Boolean Satisfiability (SAT) Problem is NP-Complete.
## \*UNIT PROPAGATION
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240108000953.png)
可以看下面的DPLL部分

## \*CLAUSE LEARNING
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240108002632.png)
**子句学习（Clause Learning）** 是一种在SAT求解器中使用的技术，特别是在基于回溯的求解器中，如DPLL算法。当求解器在搜索树中遇到冲突时，它会通过分析导致冲突的决策和推断来学习一个新的子句。这个新学习的子句被添加到原始的公式中，以防止求解器在未来的搜索中重复相同的错误，从而减少搜索空间和提高效率。
例如上面例子中，我们知道x1 = 0 ∧ x3 = 0 ∧ x6 = 0会导致矛盾，因此在原句中添加x1 ∨ x3 ∨ x6子句来避免这种情况发生
## DPLL
  
DPLL算法是大多数SAT求解器背后的主要框架。DPLL代表Davis-Putnam-Loveland-Logemann，它是一种基于二叉树遍历和回溯的算法。下面是对DPLL算法的中文解释：
1. **选择决策赋值**：在算法的每一步，首先选择一个变量并为其赋值。
2. **应用单元传播和纯文字规则**：  
    - [[CS357Lec5——Automated Reasoning#*UNIT PROPAGATION|单元传播]]：如果在公式中存在一个只包含一个未赋值变量的子句（单元子句），则必须赋值以满足该子句。
    - 纯文字规则：如果一个变量在公式中只以一种形式（非或肯定）出现，可以直接赋值。
3. **如果出现冲突则回溯**：如果赋值后出现冲突（即无法满足公式中的某个子句），则撤销最近的一些赋值并尝试其他选项。
4. **无法回溯时返回UNSAT**：如果回溯无法继续（即所有可能的赋值都尝试过了），则返回公式不可满足（UNSAT）。  
5. **继续单元传播**：如果没有冲突，继续进行单元传播。 
6. **如果公式满足则返回SAT**：如果找到一组赋值满足所有子句，返回公式可满足（SAT）。 
7. **继续进行下一个决策**：如果公式未满足，选择另一个变量进行决策赋值，重复上述步骤。

### 一些概念
1. **子句满足（Satisfied）**：如果子句中至少有一个文字（变量或其否定）被赋值为1，那么这个子句被认为是满足的。
2. **子句不满足（Unsatisfied）**：如果子句中的所有文字都被赋值为0，则该子句被认为是不满足的。
3. **单元子句（Unit Clause）**：如果一个子句尚未满足，并且除了一个文字外，其余所有文字都被赋值了，则这个子句被称为单元子句。这意味着为了满足该子句，未赋值的那个文字必须被赋予特定的值。
4. **冲突子句（Conflicting Clause）**：如果一个子句中的所有文字都已被赋值，但该子句仍然不满足，则称这个子句为冲突子句。   
5. **未解决的子句（Unresolved Clause）**：如果一个子句不符合以上任何一种情况，则称它为未解决的子句。这通常意味着该子句中还有多于一个的文字未被赋值。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240108000526.png)

### Pure Literals
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240108000750.png)
## \*SMT SOLVER DECIDING EQUALITY
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240108003644.png)
具体写法有待考究，晚点再看
## BIT-VECTOR
Most of SMT solver supports bit-vector.
Bit-vector is useful for performing calculation, representing as a compact form of data structure.
SMT solver allows all kinds of operation on bit-vector (¬, ∧, ∨, +, =, etc).
Idea: encode bit-vector satisfiability problems in propositional logic.
Use n propositional variables to encode n − bit integers.
x → (x1, … xn )
Encode arithmetic operations using hardware circuits.
# 没看懂的某种简化
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107211839.png)


# Model Construction
什么勾八

# 加法逻辑电路
有时间背一下

# SMT2
什么勾八