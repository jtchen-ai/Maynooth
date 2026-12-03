---
tags:
  - CS310
  - DFA
  - NFA
  - 有限自动机
---
# 重点
## Convert Regular Expressions to Finite Automata

## Lexical Specification → Regex in five steps
### 总体流程
![image.png|430](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231152449.png)

### Lexer -> Regex
![image.png|410](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231153212.png)
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231153221.png)
![image.png|396](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231153225.png)
在这个方法中，有一些歧义（ambiguity）
#### Ambiguity1
![image.png|399](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231153420.png)
#### Ambiguity2
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231153436.png)
#### Error Handling
如何处理error情况呢
![image.png|411](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231153507.png)

### \*Regex -> NFA
![image.png|391](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231154623.png)


![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231154712.png)

### \*NFA to DFA
就，集合之类的，之前学过，自己想


### \*DFA -> table
![image.png|350](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231155216.png)
总之很简单


## \*Finite Automata Graphs
![image.png|406](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231153847.png)
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231154042.png)


## \*DFA NFA
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231154310.png)
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231154344.png)

NFAs and DFAs recognize the same set of languages (regular languages)
DFAs are faster to execute– There are no choices to consider

