# Question



## Analysis1

### 中文版 (Chinese Version)



**1. 定义 Token（词法单元）、Lexeme（词素）和 Pattern（模式）及其示例**

- **Token (词法单元):**
  - **定义:** Token 是由 Token 名称和可选的属性值组成的一对数据。Token 名称是一个抽象符号，代表一种词法单位（例如特定的关键字或标识符）。Token 名称是解析器处理的输入符号。
  - **示例:** 标识符 (Identifier)、关键字 (Keyword)、整数 (Integer)、空白符 (Whitespace) 等。
- **Lexeme (词素):**
  - **定义:** Lexeme 是源程序中的字符序列，它与 Token 的模式相匹配，并被词法分析器识别为该 Token 的一个实例。它是实际的字符串（例如 `x`, `count`）。
  - **示例:** 具体的字符串，如 `if`（对应关键字 Token）、`pi` 或 `score`（对应标识符 Token）、`42`（对应数字 Token）。
- **Pattern (模式):**
  - **定义:** Pattern 是对 Token 的词素可能采用的形式的描述。它是一条描述词素的规则。
  - **示例:**
    - 对于标识符 Token，模式可能是：字母开头，后跟字母或数字（例如 `[a-zA-Z_][a-zA-Z0-9_]*`）。
    - 对于数字 Token，模式可能是：`[0-9]+`。
    - 对于关键字 `if`，模式就是字符序列 `i` 和 `f`。

**2. 比较 词法分析 (Lexical Analysis) 和 语法分析 (Parsing)**

词法分析和语法分析虽然都是编译器分析阶段的一部分，但它们有显著的区别：

- **处理对象与输出:**
  - **词法分析:** 处理字符 (Characters) 并将其转化为 Token (Tokens)。
  - **语法分析:** 处理 Token (Tokens) 并将其转化为语法树 (Syntax Tree / Parse Tree)。
- **使用的技术:**
  - **词法分析:** 使用正则表达式 (Regex) 或确定性有限自动机 (DFA)。
  - **语法分析:** 使用上下文无关文法 (Context-free grammars / CFG) 或解析表 (Parse Table)。
- **处理的错误类型:**
  - **词法分析:** 处理词法错误 (Lexical Errors)。
  - **语法分析:** 处理语法错误 (Syntax Errors)。

**3. 设计一个用于浮点数 (Floating-point numbers) 的正则表达式**

文档中提供了两种针对浮点数或无符号数的正则表达式设计：

- **基础设计:**
  - 直接用于浮点数的扩展正则表达式示例为：`[0-9]+\.[0-9]+`。
- **更通用的设计 (包含指数部分):**
  - 文档描述了无符号数（包含整数或浮点数）的重写规则：
    - 定义 `digit` 为 `[0-9]`。
    - 定义 `digits` 为 `digit+`。
    - **最终正则表达式:** `digits (. digits)? (E[+-]? digits)?`。
  - 这个表达式可以匹配如 `0.01234`, `6.336E4` 或 `1.89E-4` 这样的字符串。

**4. 描述如何处理词法错误 (Lexical Errors)**

词法分析器通常使用以下几种方式来处理词法错误（例如无效字符或格式错误的 Token）：

- **恐慌模式 (Panic Mode):** 跳过输入，直到找到一个有效的 Token。
- **错误 Token (Error Token):** 返回一个特殊的错误 Token。
- **日志记录 (Logging):** 记录错误的详细信息。

此外，词法分析器还会执行以下辅助任务来支持错误处理：

- 跟踪换行符的数量，以便将行号与每条错误消息相关联。
- 制作源程序的副本，并在适当的位置插入错误消息。

------



### English Version



**1. Define Tokens, Lexemes, and Patterns with examples**

- **Token:**
  - **Definition:** A token is a pair consisting of a token name and an optional attribute value. The token name is an abstract symbol representing a kind of lexical unit (e.g., a particular keyword or identifier). Token names are the input symbols that the parser processes.
  - **Examples:** Identifier, Keyword, Integer, Whitespace.
- **Lexeme:**
  - **Definition:** A lexeme is a sequence of characters in the source program that matches the pattern for a token and is identified by the lexical analyzer as an instance of that token. It is the actual string (e.g., `x`, `count`).
  - **Examples:** Specific strings such as `if` (for the Keyword token), `pi` or `score` (for the Identifier token), `42` (for the Number token).
- **Pattern:**
  - **Definition:** A pattern is a description of the form that the lexemes of a token may take. It is the rule describing the lexemes.
  - **Examples:**
    - For an Identifier token, the pattern might be: letter followed by letters and digits (e.g., `[a-zA-Z_][a-zA-Z0-9_]*`).
    - For a Number token, the pattern might be: `[0-9]+`.
    - For the keyword `if`, the pattern is simply the characters `i` and `f`.

**2. Compare Lexical Analysis and Parsing**

Although both form the analysis phase of the compiler, they have distinct differences:

- **Input and Output:**
  - **Lexical Analysis:** Deals with Characters → Tokens.
  - **Parsing:** Deals with Tokens → Syntax Tree (Parse Tree).
- **Technique:**
  - **Lexical Analysis:** Uses Regular Expressions (Regex) or Deterministic Finite Automata (DFA).
  - **Parsing:** Uses Context-Free Grammars (CFG) or Parse Tables.
- **Errors:**
  - **Lexical Analysis:** Handles Lexical errors.
  - **Parsing:** Handles Syntax errors.

**3. Design a regular expression for floating-point numbers**

The document provides two designs for regular expressions targeting floating-point or unsigned numbers:

- **Basic Design:**
  - An extended regex example specifically for floating-point numbers is: `[0-9]+\.[0-9]+`.
- **General Design (Including Exponents):**
  - The document describes rewriting rules for unsigned numbers (covering integers or floating points):
    - Define `digit` as `[0-9]`.
    - Define `digits` as `digit+`.
    - **Final Regex:** `digits (. digits)? (E[+-]? digits)?`.
  - This expression matches strings such as `0.01234`, `6.336E4`, or `1.89E-4`.

**4. Describe how lexical errors are handled**

Lexical analyzers typically handle lexical errors (such as invalid characters or malformed tokens) in the following ways:

- **Panic Mode:** Skip input characters until a valid token is found.
- **Error Token:** Return a special error token to the parser.
- **Logging:** Record the details of the error.

Additionally, the scanner performs auxiliary tasks to support error handling:

- It keeps track of the number of newline characters seen to associate a line number with each error message.
- It makes a copy of the source program with error messages inserted at the appropriate positions.











### 中文版 (Chinese Version)



**1. 定义十六进制数 (Hexadecimal Numbers) 的正则表达式**

- **注意：** 文档将此列为第 90 页的练习题，并未直接提供答案。基于文档中对字符类 (Character classes) 和数字/字母 的定义，我们可以使用文档讲授的符号构建它。
- **定义：** 十六进制数通常由数字 (0-9) 和字母 (A-F, a-f) 组成。
- **正则表达式设计：**
  - 定义十六进制数字 (hexDigit): `[0-9a-fA-F]`
  - 定义十六进制数 (hexNumber): `0[xX][0-9a-fA-F]+` (假设以标准的 0x 前缀开头) 或 `[0-9a-fA-F]+`。
  - 此设计使用了文档中介绍的字符类 `[...]` 和正闭包 `+`。

**2. 编写标识符 (Identifiers) 和关键字 (Keywords) 的正则定义**

- **标识符 (Identifiers):**
  - **定义：** 字母或数字组成的字符串，且必须以字母开头。
  - **正则定义 (Regular Definition):** `letter_(letter_ | digit)*`。
    - 其中 `letter_` 定义为 `A | ... | Z | a | ... | z | _`。
    - `digit` 定义为 `0 | ... | 9`。
  - **正则表达式 (Regex):** `[a-zA-Z_][a-zA-Z0-9_]*`。
- **关键字 (Keywords):**
  - **定义：** 语言中预定义的保留字，如 "else", "if", "begin" 等。
  - **正则定义 (Regular Definition):** 关键字的模式就是组成该关键字的字符序列。
  - **正则表达式示例：** `if` | `else` | `begin` | ...。通常缩写为字面量字符串，例如 `'else'` 等同于 `'e' 'l' 's' 'e'`。

**3. 解释 Regex 中 \*、+ 和 ? 的区别**

- **`\*` (Kleene Star / 克林闭包):**
  - 表示零次或多次重复。
  - 数学定义：`L* = ∪ L^i` (i 从 0 到无穷大)。
  - 示例：`a*` 包含空串 ε, a, aa, aaa...。
- **`+` (Positive Closure / 正闭包):**
  - 表示一次或多次重复。
  - 数学定义：`L+ = ∪ L^i` (i 从 1 到无穷大)。
  - 缩写关系：`A+` 等同于 `AA*`。
- **`?` (Optional / 可选):**
  - 表示可选元素，即零次或一次出现。
  - 示例：`digits (. digits)?` 中的小数部分是可选的。

**4. 设计 C 风格注释 (/\* ... \*/) 的正则表达式**

- **注意：** 文档将此列为第 90 页的练习题。虽然文档提供了 C++ 风格注释 (`//.*`) 的示例和字符串中排除字符 (`[^...]`) 的语法，但没有直接提供 C 风格注释的答案。
- **设计思路：** 需要匹配 `/*` 开头，`*/` 结尾，且中间部分不能包含提前闭合的 `*/`。
- **正则表达式：** `/\*([^*]|\*+[^*/])*\*+/`
  - `/\*` 匹配注释开始。
  - 中间部分 `([^*]|\*+[^*/])*` 匹配“非 * 字符”或者“是 * 但后面不跟 / 的字符”。这使用了文档中介绍的“并 (Union/Alternation)” 和“闭包 (Closure)” 概念。
  - `\*+/` 匹配注释结束。

------



### English Version



**1. Define a regular expression for hexadecimal numbers**

- **Note:** The document lists this as a practice question on page 90 and does not provide the explicit answer. However, based on the definitions of character classes and digits/letters in the text, we can construct it.
- **Definition:** Hexadecimal numbers consist of digits (0-9) and letters (A-F, a-f).
- **Regex Design:**
  - Define hex digit: `[0-9a-fA-F]`
  - Define hex number: `0[xX][0-9a-fA-F]+` (assuming standard 0x prefix) or `[0-9a-fA-F]+`.
  - This uses the character class `[...]` and positive closure `+` taught in the slides.

**2. Write regular definitions for identifiers and keywords**

- **Identifiers:**
  - **Definition:** Strings of letters or digits, starting with a letter.
  - **Regular Definition:** `letter_(letter_ | digit)*`.
    - Where `letter_` is `A | ... | Z | a | ... | z | _`.
    - Where `digit` is `0 | ... | 9`.
  - **Regex:** `[a-zA-Z_][a-zA-Z0-9_]*`.
- **Keywords:**
  - **Definition:** Predefined reserved words like "else", "if", "begin".
  - **Regular Definition:** The pattern is just the sequence of characters that form the keyword.
  - **Regex Examples:** `if` | `else` | `begin` | .... Abbreviated as literal strings, e.g., `'else'` equals `'e' 'l' 's' 'e'`.

**3. Explain the difference between \*, +, and ? in regex**

- **`\*` (Kleene Star):**
  - Represents zero or more repetitions.
  - Mathematical definition: `L* = ∪ L^i` (for i from 0 to infinity).
  - Example: `a*` includes ε, a, aa, aaa....
- **`+` (Positive Closure):**
  - Represents one or more repetitions.
  - Mathematical definition: `L+ = ∪ L^i` (for i from 1 to infinity).
  - Abbreviation: `A+` is equivalent to `AA*`.
- **`?` (Optional):**
  - Represents an optional element, meaning zero or one instance.
  - Example: In `digits (. digits)?`, the fraction part is optional.

**4. Design a regex for C-style comments (/\* ... \*/)**

- **Note:** The document lists this as a practice question on page 90. While it provides an example for C++ comments (`//.*`) and syntax for exclusion (`[^...]`), it does not explicitly solve the C-style comment problem.
- **Design Strategy:** It must match `/*` at the start, `*/` at the end, and ensure the intermediate content does not contain a premature `*/`.
- **Regex:** `/\*([^*]|\*+[^*/])*\*+/`
  - `/\*` matches the start of the comment.
  - The middle part `([^*]|\*+[^*/])*` matches "any character that is not *" OR "a * followed by something that is not /". This applies the concepts of "Union" and "Closure".
  - `\*+/` matches the end of the comment.







## 

## 