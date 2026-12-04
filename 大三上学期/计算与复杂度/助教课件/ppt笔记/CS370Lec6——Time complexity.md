---
tags:
  - CS370
  - "#图灵机"
---
# 名词
## 最坏情况分析（worst-case analysis)
考虑在某特定长度的所有输入上的最长运行时间
## 平均情况分析（average-case analysis)
考虑在某特定长度的所有输入上的运行时间的平均值
## 时间复杂度
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104120812.png)

# 大O记法（big-O notation)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104121238.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104121813.png)

# 小o记法（small-o notation）
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104122108.png)

# 分析复杂度（主要是看一下过程怎么写）
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104122353.png)

# 时间复杂度类（time complexity class)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104122706.png)


# 模型间的复杂度关系
## 多带图灵机与单带图灵机
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104123731.png)

## 确定型图灵机与非确定型图灵机

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104124327.png)

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104124940.png)

# P类
## 定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104125550.png)

## 重要性
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104125655.png)

## P类问题例子
### PATH
#### 定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104130104.png)

#### 证明
![image.png|244](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104130357.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104130443.png)
就是广搜

### RELPRIME
#### 定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104130608.png)

#### 证明
![image.png|276](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104130614.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104130837.png)

# NP类
## HAMPATH
### 定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104131509.png)

## COMPOSITES
### 定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104131639.png)


## 验证机（verifier）与多项式可验证（polynomially verfiable）
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104131809.png)
HAMPATH和COMPOSITES都是多项式可验证的
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104131939.png)

## NP定义
![image.png|444](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104131953.png)

## NP与非确定型多项式时间图灵机
非确定型多项式时间图灵机：一种非确定型图灵机，它能够在多项式时间内解决问题。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104134017.png)

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104134124.png)

## NP问题举例
### CLIQUE
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104134537.png)

## NP完全性
### SAT
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104135133.png)
### 多项式时间可规约
![image.png|700](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104135309.png)

### 多项式规约与P
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104135520.png)

### 3SAT
[[CNF（合取范式）]]
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104135641.png)

### 3SAT与CLIQUE
见实验
### NP完全性定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104135907.png)


### SAT和3SAT都是NP-complete的
证明太长了

所以CLIQUE也是NP-complete的

### VERTEX-COVER是NP完全的
看实验

### HAMPATH是图灵完全的
理论上不考

# P与NP
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104134852.png)
