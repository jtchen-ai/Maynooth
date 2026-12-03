---
tags:
  - CS310
  - LL（1）
url: https://www.bilibili.com/video/BV1Cu411m7VX/?spm_id_from=333.788&vd_source=c170f56226cb0e5fa3f0ac6ac10f72a1
---
1、文法开始符的follow set中，必须有＃
2、![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101135647.png)若follow（X），且产生式中X的后面为空，则找到其左边式子的follow set加入X的follow set
3、![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101140544.png)注意，若β是非终结符，则要把first（β）中<font color="#2dc26b">除了ε</font>以外的元素加入follow（B）
4、特殊情况，在第三种情况的基础上，如果β可以推出ε，则按照下图
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240101141307.png)
