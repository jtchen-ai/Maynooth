---
tags:
  - CS357
---
# 重点
## \*Models in Propositional Logic
### 定义
在命题逻辑中，一个公式的模型或赋值是对该公式中每个变量进行“真”或“假”赋值的过程。
A **valuation** or **model** of a formula in propositional logic is an assignment of either true or false to each variable in the formula.
### 例子
真值表是吧XD
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107185257.png)

### satisfiable & valid & unsatisfiable
- satisfiable if it is true in some model
- valid if it is true in every model (it is a tautology)
- unsatisfiable if it is false in every model
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107185538.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107185542.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107185545.png)

## \*Validity and satisfiability
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107185735.png)

## Horn Clauses
• Transforming a propositional logic formulae into CNF can be expensive.
• Formulae in CNF can be easily checked syntactically for validity but testing satisfiability is difficult.
• Horn clauses are a subclass of formulae that have much more efficient ways of deciding their satisfiability.

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107195509.png)




## \*Soundness Completeness
### Soundness
A logic is sound if whatever we can prove is true.
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107195938.png)

### Completeness
No matter what (semantically) valid sequent there are, they all have syntactic proofs in the proof system of natural deduction
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107200509.png)

### Soundness & Completeness
![image.png|350](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107200603.png)

## First Order Theories and signatures
A first-order theory consists of:
- A signature that lists the constant symbols, function symbols, predicates, and sets that are going to be defined.
- A set of axioms that are just logical formulae which define the rules that the symbols must obey.
We use these theories to buildup a library of useful properties.
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107201459.png)

## Properties of proof systems
### 一些proof system
1. **自然演绎 (Natural Deduction)**：一种直观的证明方法，强调通过引入和消除逻辑连接词来构建逻辑推理。
2. **Hilbert和Ackermann的公理系统 (Axiomatic System)**：基于一组基本公理和推理规则的系统，是Church和Turing熟悉的系统。
3. **Davis和Putnam的分辨率算法 (Resolution Algorithm)**：一种用于自动定理证明的算法，特别适用于命题逻辑，与Z3工具（Spec#的一部分）中使用的算法相似。
4. **Jean-Yves Girard的证明网 (Proof Nets)**：用于线性逻辑的系统，专注于逻辑中的资源和消耗概念，是一种更复杂的证明系统。
### prove system的一些property
1. **可靠性（Soundness）**：如果一个证明系统仅允许我们证明实际上是真实的事物，那么这个系统是可靠的。这意味着系统中所有可证明的命题都是真实的。
2. **完备性（Completeness）**：如果一个证明系统允许我们证明所有实际上是真实的事物，那么这个系统是完备的。这意味着系统中所有真实的命题都可以在该系统内被证明。
3. **一致性（Consistency）**：如果一个证明系统永远不允许我们同时证明某个公式φ及其否定形式¬φ，那么这个系统是一致的。一致性保证了系统中不会出现自相矛盾的证明。
4. **可判定性（Decidability）**：如果我们能够实现一个算法，当给定一个公式φ作为输入时，该算法能回答“是”（如果φ是可证明的）或“否”（如果φ不是可证明的），那么这个证明系统是可判定的。寻找这样一个算法被称为“判定问题”（Entscheidungsproblem）。

# CNF
[[CNF（合取范式）]]

# satisfaction relation
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107201011.png)

# Peano
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107201750.png)
看不懂，大概就是给一些公理归纳了一下


# complexity
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107202753.png)
提到了一些复杂性和可判定等
[[CS370Lec3——Undecidability]]