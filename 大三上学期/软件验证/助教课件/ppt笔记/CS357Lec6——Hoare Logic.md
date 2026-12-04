---
tags:
  - CS357
---
# 重点
## \*Programming Rules examplesnotes


# 霍尔逻辑Hoare Logic
霍尔逻辑（Hoare Logic）是一种用于程序正确性证明的形式方法。它主要用于证明程序的正确性，即程序能够按照预期正确地执行。霍尔逻辑中的核心概念是霍尔三元组（Hoare Triple），它表示为：

⦇φ⦈ S ⦇ψ⦈
这里，“S”代表一段程序代码，“φ”是程序执行前的逻辑表达式（前置条件），而“ψ”是程序执行后的逻辑表达式（后置条件）。
霍尔三元组的含义是： “如果程序在满足前置条件φ的状态下开始执行，那么它将终止在满足后置条件ψ的状态。”
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240108011610.png)

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240108171056.png)

# Programming Rules Assignment(赋值)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240108171039.png)

# Programming Rules Composition(合成)

# Programming Rules Selection(if)

# Programming Rules Iteration(while)