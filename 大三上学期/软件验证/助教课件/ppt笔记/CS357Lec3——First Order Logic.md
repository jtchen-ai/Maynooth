---
tags:
  - CS357
---
# 重点
## Predicates
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107161621.png)

### 谓词的定义
谓词通常写作p(x1​,x2​,…,xn​) 的形式。
谓词类似于返回布尔值的函数。当其代表的关系对于给定的参数 x1​,x2​,…,xn​ 成立时，谓词返回“真”（true）
对于任何给定的谓词，其参数的数量是固定的。在上面的例子中，参数的数量是 n。
参数的数量被称为谓词的“元数”（arity）。元数指明了谓词需要多少个参数。
元数的不同分类包括零元（nullary）、一元（unary）、二元（binary）、三元（ternary）等，直到 n 元（"n-ary"）。

### binary predicates
非常常见，所以直接中缀(infix)符号，而不是常见的前缀
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107171019.png)

### unary predicates
一元谓词也很常见
例如：is-even, is-positive, is-prime, is-human.....
每个一元谓词都直接对应于一个集合
这样的谓词被称为集合的特征谓词

### Nullary Predicates
一般描述一些很零碎的情况
由于没有参数，在逻辑上，我们经常省略为它们写圆括号；因此，我们写p，q，r，……而不是p（），q（），r（），..。
In logic these are usually called <font color="#2dc26b">propositions</font>
A proposition is just a special case of a predicate
## The Quantifiers Semantics Terms
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107172104.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107172309.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107172620.png)

## Formulae of Predicate Logic
### Term
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107181344.png)

## BNF
![[BNF(Backus Naur Form)]]

## Scope
• The proof rules for the quantifiers ∀ and ∃ involve manipulating variables.
• The important thing here is to make sure that you don’t cause a variable to change its scope inappropriately.
• We write i ∶ S to denote the introduction of a variable i of type S into a section of a proof.
• In written proofs we also put a box around the lines where we use variable i so we can keep track of its scope.

### 自由变量与约束变量
- **自由变量（Free variables）**：在谓词逻辑的公式中，如果一个变量的出现不在任何量词的作用范围内，那么这个变量就被称为自由变量。换句话说，如果在公式的解析树中，从这个变量节点向上追溯，没有经过任何形如 ∀x 或 ∃x 的节点，那么这个变量就是自由的。自由变量可以被视为没有特定值的变量，它们为公式提供了一种通用性或泛化的特性。
    
- **约束变量（Bound variables）**：相反，如果一个变量出现在某个量词（全称量词 ∀ 或存在量词 ∃）的作用范围内，那么这个变量被称为约束变量。这意味着从这个变量节点在解析树中向上追溯，会经过一个形如 ∀x 或 ∃x 的节点。约束变量通常在公式中具有局部的意义，它们的值或存在性是受到该量词约束的。

举例来说，考虑以下公式：$$∀x P(x, y)$$
在这个公式中，x 是一个约束变量，因为它出现在全称量词 ∀x 的作用范围内。而 y 是一个自由变量，因为它没有被任何量词直接约束。

For ∀x φ, we say that φ is the scope of ∀x.
For ∃x φ, we say that φ is the scope of ∃x.
值得注意的是，当我们谈论量词的作用范围时，这个范围是减去任何 φ 的子公式中的同样形式的量词。也就是说，如果 φ 内部有另一个相同变量的量词（如 "∀x ψ" 或 "∃x ψ"），那么这些内部量词的范围并不算作外部量词的作用范围。



## Substitution
在谓词逻辑中，替换（Substitution）是一个重要的概念。给定一个变量 x，一个项 t 和一个公式 φ，替换操作 φ\[t/x\] 指的是用项 t 替换公式 φ 中所有自由出现的变量 x。
### example1
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107184034.png)
替换操作 φ\[f(x, y)/x] 是指将公式 φ 中所有自由出现的 x 替换为 f(x, y)。然而，在这个公式中没有 x 的自由出现，因为它们都被量词 ∀x 约束了。由于没有自由出现的 x 可以被替换，所以即使执行了替换操作，公式也保持不变。
### example2
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107184117.png)

## \*Natural Deduction Proof Rules for Predicate Logic
自然演绎证明法在谓词逻辑中的应用与命题逻辑中相似，但增加了一些专门处理量词和等号的证明规则。同时，之前在命题逻辑中建立的证明规则（如与、或等逻辑连接词的使用）也被应用于谓词逻辑中的逻辑公式。
具体地：
1. **量词处理规则**：在谓词逻辑中，增加了处理全称量词（∀，"对所有"）和存在量词（∃，"存在"）的引入和消除规则。这些规则允许证明者在逻辑推理中正确地引入或去除量词。
2. **等号处理规则**：等号（=）在谓词逻辑中也有特定的处理规则，这些规则允许在推理中正确地使用和处理等式。
3. **命题逻辑证明规则的重用**：谓词逻辑中的逻辑公式仍然适用命题逻辑的证明规则。这意味着与命题逻辑相关的所有证明技术（如逻辑连接词的使用）在谓词逻辑中仍然有效。


### equality
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107184319.png)

### \*for all
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107184359.png)

### \*for exists
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107184438.png)





# operators
![[逻辑符号]]
# Formulae of Predicate Logic
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107182145.png)

# parse tree
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240107182310.png)
没看懂

