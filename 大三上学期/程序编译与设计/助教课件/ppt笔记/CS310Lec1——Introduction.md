---
tags:
  - CS310
---
# 重点
## Structure of Compiler
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231134024.png)

### lexical Analysis
识别单词（字母以上的最小单位）
[[CS310Lec3——Lexical analysis]]
[[CS310Lec4——Implementation]]
### Parsing
识别句子
Parsing = Diagramming Sentences（The diagram is a tree）
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231134344.png)
[[CS310Lec5——Parsing]]

### Semantic Analysis
Once sentence structure is understood, we can try to understand “meaning”
Compilers perform limited semantic analysis to catch inconsistencies
[[CS310Lec9——Semantic Analysis]]
### Optimization
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231134122.png)

### Code Generation
Typically produces assembly code
Generally a translation into another language : Analogous to human translation

## changes and updates
### Issues
Compiling is almost this simple, but there are many pitfalls
• Example: How to handle erroneous programs?
Language design has a big impact on the compiler

### Compilers Today
The overall structure of almost every compiler adheres to our outline
The proportions have changed since FORTRAN
- Early: lexing and parsing most complex/expensive
- Today: optimization dominates all other phases, lexing and parsing are well understood and cheap

# Compilers Function
variable binding
semantic check
Optimization
Code Generation

# IR(intermediate representations)
![image.png|275](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231125120.png)

![image.png|275](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231125219.png)
