---
tags:
  - CS310
  - LL（1）
url: https://www.bilibili.com/video/BV1GR4y137Qy/?spm_id_from=444.41.top_right_bar_window_history.content.click
---
# 先消除左递归和回溯

![[消除左递归]]

![[消除回溯]]

# 再找first集和follow集
![[寻找first sets]]

![[寻找follow sets]]

# 最后直接构造
题目：
![image.png|219](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101142005.png)

经过上面两步骤：
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101142031.png)

构造LL(1)分析表：
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101142051.png)
行是终结符，列是非终结符

随后看first集开始填写表
（1）若first集中的元素不是ε
![image.png|575](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101142406.png)
有时候要往后推一步，找出式子
![image.png|600](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101142530.png)
（2）若first集中的元素是ε
![image.png|550](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101142633.png)
根据follow集填写表

# 如何确定是否为LL(1)文法
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101143447.png)
分析式子中有多种产生式的式子，例如下面俩
![image.png|174](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101143527.png)
简化为A -> α | β （此处的α取该生产式的第一个字母）
根据β是否为ε分类讨论
- 若不是，则如果First(α) 和First(β)的交集为空集，则为LL(1)文法
- 若是，则如果First(α) 和Follow(A)的交集为空集，则为LL(1)文法
针对上述例子![image.png|429](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101143833.png)
