---
tags:
  - CS310
---
# 重点
## Shift-Reduce Parsing issue and handles
### issue
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101153913.png)

### handle
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101154101.png)
即，通往start  symbol必要路上的步骤和点是handle

### fact2
fact1在上一课
In shift-reduce parsing, handles appear only at the top of the stack, never inside

目前没有高效的算法取识别handle，XD

## \*Viable Prefixes and NFA Recognizing Viable Prefixes
### Viable Prefixes
![image.png|475](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101155023.png)
简单来说，可行前缀是栈中的内容，它代表了在当前解析步骤中，可以被进一步分析（通过移进或归约）的部分。


## \*Items and Items Valid for a Prefix
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101155703.png)

## DFA Translation
这个和上面这个都看视频
[4-9LR分析法概述_哔哩哔哩_bilibili](https://www.bilibili.com/video/BV1dL4y1H7T8?p=27&vd_source=c170f56226cb0e5fa3f0ac6ac10f72a1)

# SLR分析
![image.png|326](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101190124.png)
同理没有很懂，多看视频

# LR（1）项目集
