---
tags:
  - CS370
---
# 可规约性
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102134502.png)

A is reducible to B:
-  A is undecidableB is undecidable
-  B is decidable A is decidable
# Reduce $A_{TM}$ to $HALT_{TM}$
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102134935.png)

# 计算历史
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102135214.png)

## 线性界限自动机不可判定
### 定义：![[线性界限自动机（linear bounded automaton，LBA）]]
### $A_{LBA}$= {<M,w>|M is an LBA that accepts input w}可判定
#### 引理
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102135907.png)

#### 证明
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102140210.png)

# 一个简单的不可判定问题（波斯特对应问题(Post Correspondence Problem, PCP)）
## 问题定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102140746.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102140852.png)

## MPCP
![Uploading file...00q72]()

## PCP不可判定
证明很长，感觉考不到，了解即可吧

# 映射可规约（了解即可）
## 定义
![image.png|500](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102142552.png)

## If A ≤m B and B is decidable, then A is decidable
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102142736.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102142802.png)

## 一些例子
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102143136.png)

## 其它定理与推论
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102143331.png)

# 4.6
没看懂，但是rice 理论大概率考（参考收集聊天记录
所以晚点再看看！！！！！