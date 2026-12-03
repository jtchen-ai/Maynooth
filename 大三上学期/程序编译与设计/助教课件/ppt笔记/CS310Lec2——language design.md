---
tags:
  - CS310
---
# 重点

## Language Evaluation Criteria
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231135256.png)

## Abstraction, Types,reuse
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231135357.png)


## Trends and motivations
### trends
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231135507.png)
### （motivation）Why Study Languages and Compilers ?
Increase capacity of expression
Improve understanding of program behavior
Increase ability to learn new languages
Learn to build a large and reliable system
See many basic CS concepts at work

# class
A class is a collection of attributes and methods
Instances of a class are objects

Object is the super class for all other classes
IO, Int, String and Bool are basic types (in JAVA parlance primitive types), and cannot be inherited
Multiple inheritance is not allowed
Restricted Function overriding

# Attributes
Local variables
Scope lasts until the class
Garbage collection is automatic

# Method
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231132247.png)

# EXPR
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231132654.png)

# methods
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231231133200.png)

# Type safety
A well-typed program cannot result in runtime type errors

# Cool Memory Management
Memory is allocated every time new is invoked
Memory is deallocated automatically when an object is no longer reachable
Done by the garbage collector (GC) There is a Cool GC