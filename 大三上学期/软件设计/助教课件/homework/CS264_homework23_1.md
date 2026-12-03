**Please draw a structure diagram to illustrate the interpreter pattern and explain its roles’ duties.**
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231223230020.png)
- AbstractExpression: Typically an interface with an interpret method. Need to pass a context object to this method.
- TerminalExpression: Used for terminal expressions. A terminal expression does not need other expressions to interpret. These are basically leaf nodes (i.e., they do not have child nodes) in the data structure.
- NonterminalExpression: Used for nonterminal expressions. Also known as AlternationExpression, RepititionExpression, or SequenceExpression. These are like composites that can contain both the terminal and nonterminal expressions. When you call interpret() method on this, you basically call it on all of its children.
- Context: Holds the global information that the interpreter needs. 
- Client: Calls the interpret() method. It can optionally build a syntax tree based on the rules of the language.