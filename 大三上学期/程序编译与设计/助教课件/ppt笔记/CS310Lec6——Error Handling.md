---
tags:
  - CS310
  - C
---
# 重点
## Error kind
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101101715.png)

## Syntax Error Handling
Error handler should
- Report errors accurately and clearly
- Recover from an error quickly
- Not slow down compilation of valid code

从简单到复杂Panic mode，Error productions，Automatic local or global correction
### Panic mode
When an error is detected:
-  Discard tokens until one with a clear role is found
-  Continue from there
![image.png|438](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101102029.png)
### Error productions
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101102410.png)
### Local and Global Correction
• Idea: find a correct “nearby” program
- Try token insertions and deletions
- Exhaustive search
• Disadvantages:
- Hard to implement
- Slows down parsing of correct programs
- “Nearby” is not necessarily “the intended” program
- Not all tools support it

## \*AST
讲的很少，直接看例子吧，总之没懂
![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101103656.png)
AST省略了括号等无关信息，只专注于重要信息

## \*Recursive Descent Parsing
从grammar中递归所有可能，直到得到正确结果


### 一些函数
递归下降解析器（Recursive Descent Parser）中，提到了一些布尔函数的定义，这些函数用于检查令牌流（token stream）中的匹配情况。这些函数是递归下降解析器的核心组成部分，它们用来识别和处理不同的语法结构。
![image.png|350](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101104754.png)

![image.png|350](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101105015.png)

![image.png|350](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101105022.png)

但是在某些情况下，这种方法是不适用的
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101105658.png)
## Elimination of Left Recursion
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101110119.png)


# Syntax Error Recovery: Past and Present
![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101103055.png)







