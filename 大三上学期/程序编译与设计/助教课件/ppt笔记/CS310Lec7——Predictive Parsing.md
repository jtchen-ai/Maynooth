---
tags:
  - CS310
  - LL（1）
---
# 重点
## \*LL(1)
LL(1) is a recursive descent variant without backtracking
[[构造LL(1)文法]]
## \*Computing First Sets
课件上的看不懂
[[寻找first sets]]
## \*Computing Follow Sets
课件上的看不懂
[[寻找follow sets]]
## Bottom-Up Parsing
• Bottom-up parsing is more general than top-down parsing
- And just as efficient
- Builds on ideas in top-down parsing
• Bottom-up is the preferred method
### 不需要left-factored grammars
![image.png|350](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101150011.png)

### fact1
A bottom-up parser traces a rightmost derivation in reverse
没懂
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101150317.png)
fact2在下一课
## Shift-Reduce Parsing
自底向上的解析只使用两种操作：Shift 和 Reduce

### Shift
![image.png|310](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101150431.png)
此处的|类似于图灵机中的指针，只起到分割（标记）字符串的租用

### Reduce
![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101150511.png)

### example
语法：![image.png|194](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101150601.png)

![image.png|370](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101150545.png)

# Predictive Top-Down Parsers
预测性自顶向下解析器（Predictive Top-Down Parsers）是一种特殊类型的递归下降解析器。这种解析器能够“预测”在解析输入时应该使用哪个产生式（production）。关于预测性自顶向下解析器的解释如下：
1. **预测性**：这种解析器通过查看接下来的几个令牌（tokens）来预测应该选择哪个产生式进行解析。这是通过利用所谓的“前瞻”（lookahead）机制实现的，即提前查看接下来的一定数量的令牌。
2. **无需回溯(No backtracking)**：与一般的递归下降解析器不同，预测性解析器不需要回溯。在普通的递归下降解析器中，如果选择了错误的产生式，解析器需要回溯并尝试其他的产生式。而在预测性解析器中，由于能够准确预测产生式，因此可以避免这种回溯过程。
3. **接受LL(k)文法**：
    - **L** 表示从左到右（Left-to-right）扫描输入。
    - 第二个 **L** 表示产生左最派生（Leftmost derivation），即在推导过程中总是首先替换最左边的非终结符。
    - **k** 表示基于接下来的k个令牌来做出预测。
    - 实际应用中，通常使用LL(1)文法，即只根据接下来的一个令牌来预测产生式。

# LL（1）Parsing Example
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101144939.png)
就，看Stack的第一个符号和input的第一个符号，然后再LL(1)的分析表中直接找action，最后消消消

# First 和 Follow的定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101145219.png)
