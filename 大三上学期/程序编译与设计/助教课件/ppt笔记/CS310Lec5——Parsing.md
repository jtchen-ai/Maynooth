---
tags:
  - CS310
  - Parser
  - CFG
---
# 重点
## Limitations of regular languages
Many languages are not regular
Strings of balanced parentheses are not regular:$\{\sideset{^i}{}()^i | i = 0\}$

## The Role of the Parser
Parser must distinguish between valid and invalid strings of tokens

## \*Context-Free Grammars,advantages, structure, notes and Key Idea, The Language of a CFG, Derivations...
### CFG
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231232111.png)
### Key Idea
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231234444.png)
### note
一些我觉得没用的note，但既然重点提到了，就记录一下
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231234906.png)

### derivation
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231235026.png)

### Left-most and Right-most Derivations

Left most Derivations: At each step, replace the left-most non-terminal
Right most Derivations: At each step, replace the right-most non-terminal
## Parse tree

## Ambiguity and solutions of handling it
### ambiguity1
![image.png|300](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231235622.png)

### handling
Most direct method is to rewrite grammar unambiguously

### ambiguity2
Ambiguity: The Dangling Else
![image.png|293](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101001154.png)
当有多个if语句嵌套而没有足够的else与之匹配时，解析器或编译器可能无法确定哪个if语句与某个特定的else相对应

### handling
巧妙！
![image.png|506](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101001417.png)


## Precedence declarations
![image.png|308](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101001835.png)

![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101001846.png)
有点没看懂
![image.png|325](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101002017.png)

# The Functionality of the Parser
• Input: sequence of tokens from lexer
• Output: parse tree of the program(Conceptually, but in practice parsers return an AST)
![image.png|381](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231160620.png)

# Lexical Analysis  and Parser
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231160156.png)
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231160159.png)
