---
tags:
  - CS370
  - "#图灵机"
---
# 通用图灵机
用二进制把众多状态给表示
通用图灵机U有下列性质：在输入“M”“w”上 停机当且仅当M在输入w上停机，即U("M""w") = "M(w)"
通用图灵机是三带图灵机
- 第一条带包含M当前带内容的编码
- 第二条带包干M自身的编码
- 第三掉带包含在被模拟的计算中M当前的状态的编码


# 停机问题

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102123546.png)
没懂

# $A_{TM}$ = {<M,w>|M is a TM and M accepts w}
## $A_{TM}$ is undecidable
前置：
[[对角化方法（diagonalization）]]
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102131631.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102131643.png)

即，假设 $A_{TM}$是可判定的，首先构造H判定$A_{TM}$，再在H的基础上构造D，最后将D自身作为输入传入D，最终得到矛盾的结果

对角化的使用：![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102131756.png)

## $A_{TM}$ is Turing-Recognizable
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102131914.png)

# $E_{TM}$ is undecidable
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103231059.png)
比较绕，慢慢看

# 不可识别
## 补图灵可识别（co-Turing-recognizable）
如果一个语言是图灵可识别语言的补集，则称它是补图灵可识别的
## 一个语言是可判定的 iff 它和它的补都是图灵可识别
或者说，它既是可识别的，也是补图灵可识别的
![image.png|350](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102132355.png)

### 推论:$\neg A_{TM}$不是图灵可识别的
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240102132730.png)
