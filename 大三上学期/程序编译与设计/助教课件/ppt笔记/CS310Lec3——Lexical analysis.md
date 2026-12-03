---
tags:
  - CS310
  - 正则表达式
---
# 重点
## Issues：Lookahead, Ambiguities

## Tokens
### 什么是token
A syntactic category
– In English: noun, verb, adjective, …
– In a programming language: Identifier, Integer, Keyword, Whitespace, …

A token class corresponds to a set of strings
### 例子
- Identifier: strings of letters or digits, starting with a letter
- Integer: a non-empty string of digits
- Keyword: “else” or “if” or “begin” or …
- Whitespace: a non-empty sequence of blanks, newlines, and tabs
### token的用处
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231141410.png)
根据角色对程序子字符串进行分类
解析器（parser）依赖于标记性的区别
即，它的本身功能是分类，其次是为下一步提供基础
## Designing a Lexical Analyzer
###  step1：Define a finite set of tokens
一个有限的token集合被用来描述所有的感兴趣的项目。这些项目包括标识符（identifiers）、整数（integers）、关键字（keywords）等

Token的选择取决于：**编程语言（Language），***解析器的设计（Design of Parser）**

### step2;Describe which strings belong to each token
例如：![image.png|275](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231142145.png)

完成这两步其实就已经实现了，具体实现见下面（Lexical Analyzer: Implementation）
## Lookahead
“Lookahead” may be required to decide where one token ends and the next token begins
![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231143538.png)
懂得都懂
## \*Regular language and regular expressions
There are several formalisms for specifying tokens
Regular languages are the most popular
- Simple and useful theory
- Easy to understand
- Efficient implementations
The standard notation for regular languages is regular expressions.
![image.png|500](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231150804.png)

## 5 constructs
![image.png|409](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231150838.png)
上面有具体的

## \*Syntax vs. Semantics
在讨论编程语言或形式化语言时，"语法（Syntax）"和"语义（Semantics）"是两个核心概念。它们分别描述了语言的形式结构和意义内容。
![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231151225.png)
![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231151256.png)

Syntax refers to the rules of structure and format in a programming language. It dictates which combinations of characters and symbols are valid. If the code violates these rules, it results in a syntax error.

Semantics, on the other hand, pertains to the actual meaning and behavior of expressions and statements in the code. Even if the code is syntactically correct, incorrect semantics can lead to program behavior that does not meet expectations.
# Lexical Analyzer: Implementation
1. Classify each substring as a token
   对每个子字符串进行分类，识别为一个token：这意味着词法分析器需要能够读取源代码，并将其分解成一系列的tokens。这些tokens通常包括关键字、标识符、字面量、操作符等。
2. Return the value or lexeme (value) of the token
   返回每个token的值或词素（lexeme）：词素是构成token的实际字符串。例如，在表达式 `int x = 5;` 中，`int` 是一个关键字token，它的词素就是字符串 "int"；而数字 `5` 是一个整数token，它的词素就是字符串 "5"。

因此，词法分析器通常返回token和词素的配对，例如（TOKEN_TYPE, lexeme）。除此之外，词法分析器还可能提供额外的信息，比如token出现的行号、文件名等，这些信息在后续的编译过程中，尤其是在生成错误消息时非常有用。

# Lexical Analysis in FORTRAN
在早期的FORTRAN版本中，空格（Whitespace）字符通常被忽略，这意味着变量名或其他标识符中的空格不会影响其解释。（这是非常糟糕的设计）

在FORTRAN中进行词法分析时，有两个重要的点需要注意：
1. **字符串的分割目标**：词法分析的主要目标是将整个源代码字符串分割成多个token。这通常是通过从左到右逐个读取字符来实现的，每次识别出一个token。
2. **Lookahead**：在某些情况下，决定一个token何时结束以及下一个token何时开始，可能需要向前看更多的字符。

# Lexical Analysis in PL/I
PL/I keywords are not reserved
```PL/I
IF ELSE THEN THEN = ELSE; ELSE ELSE = THEN
```
即，关键词不保留（神秘）
它的问题：
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231144029.png)
即有些时候无法准确识别，因此需要lookahead
