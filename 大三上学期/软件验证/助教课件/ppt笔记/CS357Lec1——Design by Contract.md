---
tags:
  - CS357
---
# 重点
## Key concept  Main Principle
### Key concept
1. The supplier
   Wrote the class code; documents it, maintains it; knows about the class implementation; publishes the class interface
2. The client
   Uses the class in their own code; reads the documentation (presumably); knows about the class interface; knows nothing about the implementation

### Main principle
Every public method has a precondition and a postcondition
- The <font color="#2dc26b">precondition</font> expresses the constraints under which the method will function properly
- The <font color="#2dc26b">postcondition</font> expresses what will happen when a method executes properly
Preconditions and postconditions are boolean-valued expressions- i.e. they evaluate to true/false

## \*Availability Inheritance for precondition postcondition
### precondition
When A is a superclass of B
Preconditions of methods in B cannot demand more than preconditions of methods in A
### postcondition
When A is a superclass of B
Every B-method that overrides an A method must (at least) establish the A-method’spostcondition

In logic terms, a B-method’s postcondition must imply the postcondition of any overridden version of that method in A
### invariants
If A is a superclass of B
In logic terms, B’s class invariants must imply A’s class invariants.

### summary
In summary, if A is a superclass of B, then you’rewriting B, you can:
- strengthen the class invariant
- weaken the precondition of overridden methods
- strengthen the postcondition of overridden methods
## Class invariants
A class invariant is just an assertion involving the (class and) instance variables
- All objects of the class must satisfy the invariant at all stable times, i.e.:
	  – After the execution of any of the constructors
	  – Before and after the execution of every public method

• Corollary (1): Private methods can violate the invariant
• Corollary (2): It is the class supplier’s job to make sure the constructors and public methods maintain the invariant

### 结果
- If you don’t define a constructor,then the default constructor(or the class initialisation code) must establish the invariant

- The class invariant is effectively and-ed with both the precondition and the postcondition of each public method.

- Consequences for the supplier when writing a public method: 
	  – Benefit: can assume that the invariant holds at the start of the method
	  – Obligation: must ensure that the invariant holds at the end of the method
## Obligations and Benefits

# Design by Contract（DBC）
契约式模式（DBC）
 [[CS357Lec1——Design by Contract#Key concept Main Principle|主要角色和原则]]
# 断言
assertions
1. **断言不是输入检查机制**：
    
    - 断言是软件之间的合约。它们用于确保软件的不同部分在预期和定义良好的条件下相互作用。
    - 断言不用于软件与用户之间的交互检查，也不用于软件与设备的交互检查。例如，不应使用断言来验证用户输入的有效性或设备输入的正确性。
    - 来自设备或用户的错误输入应该通过编写适当的代码来处理。这通常涉及到输入验证、错误处理和用户反馈等方面。
2. **断言不是控制结构**：
    
    - 在正常运行且无错误的软件中，断言不应该被触发。断言的触发通常表示存在编程错误或逻辑上的问题。
    - 你的代码不应该尝试捕获一个断言异常并修复问题。断言异常的出现通常指向更深层次的设计或逻辑问题，这些问题应该通过改进代码逻辑来解决，而不是仅仅在运行时尝试处理异常。
    - 可以将断言与异常进行对比。虽然异常处理是程序控制流的一个组成部分，但异常和断言都不应该被用作控制程序流的主要机制。