---
tags:
  - CS370
  - "#图灵机"
---
# The Recursion Theorem
有点抽象，总之最后是
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103222041.png)
这样就通过A和B构造出了SELF

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103222519.png)
这部分没看懂，有空细看

## 使用
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103223042.png)

## 应用
### 计算机病毒（computer virus）



### $A_{TM}$ is undecidable
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103223920.png)

### Rice’ theorem
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103224133.png)
跟上一课一样没看懂，之后统一看

#### 定义
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104195854.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104231514.png)

#### 证明
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104200012.png)

#### 证明2
![b4fa14bc9319ff7c0367c13bfd3a1797.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/b4fa14bc9319ff7c0367c13bfd3a1797.png)


#### 证明3
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240104204015.png)


# Turing Reducibility
## oracle
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103224810.png)

## 用$A_{TM}$的谕示去解答$E_{TM}$问题
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103225838.png)
1. 首先，对于输入的图灵机M，我们构造一个新的图灵机N。图灵机N的定义是：对于任何输入，它会尝试用M去接受所有可能的字符串。如果M接受了至少一个字符串，N就接受当前的输入。
2. 然后，我们使用预言来询问：“图灵机N是否会接受输入0？”这实际上等同于询问：“N是否接受任何输入？”
3. 如果预言的答案是“不接受”（NO），这意味着M的语言是空的，因为M没有接受任何字符串。因此，我们的算法会接受输入的图灵机M。
4. 相反，如果预言的答案是“接受”（YES），这意味着存在至少一个字符串被M接受，因此M的语言不是空的，我们的算法会拒绝输入的图灵机M。
通过这种方式，有预言功能的图灵机可以决定ETM问题。这个过程表明，ETM问题可以通过ATM问题来“图灵可归约”（Turing reducible），这就是说，我们可以通过解决ATM问题来解决ETM问题。

所以$T^{A_{TM}}$判定$E_{TM}$，因此$E_{TM}$ 是相对于$A_{TM}$可判定的(decidable relative)

## 图灵可规约
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103230254.png)

### 定理1
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103230331.png)

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103231235.png)

# 没看懂
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240103231624.png)
