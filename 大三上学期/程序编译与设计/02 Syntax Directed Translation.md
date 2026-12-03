# 02 Syntax Directed Translation

## 编译器的阶段

- 分析阶段（将源代码分解为组成部分并产生中间表示/IR
- 综合阶段（将IR翻译成目标程序）

## 语法制导翻译 Syntax Directed Translation

- 将语法规则与语义动作相结合的方法
- 它使得在解析（parsing）过程中就能够生成中间代码。
- 两种形式：抽象语法树（AST）和三地址指令（Three-Address Instructions）





```
1: i = i + 1
2: t1 = a [ i ]
3: if t1 < v goto 1
```





解析 → 生成中间代码 → 生成解析树

*(流程图内容：source program -> [Lexical Analyzer] -> tokens -> [Parser] -> syntax tree -> [Intermediate Code Generator] -> three-address code; 下方连接 Symbol Table)*

## 三地址指令 Three-Address Instructions

- 形如 x = y op Z 的指令，op 是一个二元运算符
- x 是操作结果的地址，y 和 z 是操作数的地址

Plaintext

```
1: i = i + 1
2: t1 = a [ i ]
3: if t1 < v goto 1
```

## 上下文无关语法 CFG 

Plaintext

```
list  →  list + digit
list  →  list - digit
list  →  digit
digit →  0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9
```

# 派生

按照规则应用顺序生成字符串序列的过程，分为最左派生和最右派生。 分析树以图形方式展示了如何从开始符号推导出语言中的一个字符串。

- **二义性（Ambiguity）**：一个字符串具有多于一棵分析树，会导致语义混淆。
- **运算符的结合性（Associativity）**：定义相同优先级的运算符的分组方式（左结合或右结合）。
- **运算符的优先级（Precedence）**：定义运算符的绑定强度（例如 * 高于 +）。

*(图中包含两棵分析树的示例，左侧为 list - digit 的结构，右侧为 right = right 的结构)*

------

### 

# 实现机制

根据数据类型、代码位置等相关联的量（通常用于**自底向上**的解析），生成解析树

Plaintext

```
E → E + T { E.val = E.val + T.val }
T → T * F { T.val = T.val * F.val }
F → id { F.val = id.val }
```

关于树的遍历，有深度优先搜索、前序遍历和后序遍历， 其中后序遍历与**后缀表示法（Postfix Notation）和自底向上求值**保持一致。

对于右树：9 - 5 - 2 其后序遍历为：9 5 - 2 -

*(图中包含两棵树的遍历过程以及代码生成的语义动作，如 {print('+')}, {print('-')}, {print('2')} 等)*