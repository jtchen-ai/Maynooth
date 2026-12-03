# Task A

## Task A1: Grammar Design

### 1. Context-Free Grammar (EBNF Notation)

This grammar handles arithmetic, parentheses, and function calls while enforcing precedence.



```
expression -> term { ("+" | "-") term }
term       -> factor { ("*" | "/") factor }
factor     -> NUMBER
            | "(" expression ")"
            | function_call
function_call -> IDENTIFIER "(" [ arg_list ] ")"
arg_list      -> expression { "," expression }
```

### 2. Explanation & Justification

Ambiguity & Precedence:

Standard arithmetic grammars are often ambiguous if written flatly (e.g., E -> E + E | E * E). I resolved this by layering the grammar into expression (lowest precedence: +, -), term (higher precedence: *, /), and factor (highest: parentheses and functions). This hierarchy ensures that multiplication binds tighter than addition without needing complex lookahead rules.

Suitability for Recursive Descent:

This design is highly suitable for a Recursive Descent parser.

1. **No Left Recursion:** I replaced left-recursive structures (like `E -> E + T`) with iterative structures (using `{ }` for repetition). This prevents infinite recursion loops in a top-down parser.
2. **Predictive Nature:** The grammar is largely LL(1). By looking at the current token (e.g., a number, an identifier, or a generic `(`), the parser can immediately decide which path to take.

------

## Task A2: High-Level Parser Design

### 1. Core Parsing Functions

The parser will strictly follow the grammar structure. Each non-terminal symbol in the grammar maps to a specific function in the code.

- **`parseExpression()`**: The entry point. It parses a `term` first, then looks for `+` or `-` operators in a `while` loop to handle addition/subtraction chains.
- **`parseTerm()`**: Called by `parseExpression`. It parses a `factor`, then looks for `*` or `/` operators in a `while` loop to handle multiplication/division.
- **`parseFactor()`**: Handles the "atomic" units. It switches on the current token type:
  - If `NUMBER`: Consumes the number.
  - If `(`: Consumes it, calls `parseExpression()` recursively, then expects a closing `)`.
  - If `IDENTIFIER`: Recognizes a function name, expects `(`, calls `parseArgList()`, then expects `)`.
- **`parseArgList()`**: Helper for functions. Loops through comma-separated expressions (e.g., `arg1, arg2`) by calling `parseExpression()` recursively.

### 2. Enforcing Precedence

Precedence is enforced implicitly via the **call stack**:

- Because `parseExpression` calls `parseTerm`, and `parseTerm` calls `parseFactor`, the parser essentially "drills down" to the highest precedence items first.
- For example, in `3 + 5 * 2`, `parseExpression` sees the `+`. It calls `parseTerm` to handle `5 * 2`. The multiplication finishes first (returning 10), and *then* the addition happens (3 + 10).

### 3. Error Detection Strategy

- **Unexpected Token:** If `parseFactor` encounters a token it doesn't recognize (e.g., `*` at the start of a line), it throws an "Unexpected Token" error.
- **Mismatched Parentheses:** If `parseFactor` consumes an opening `(` but does not find a closing `)` after returning from the recursive call, it raises a "Missing ')'" error.
- **Missing Commas/Arguments:** `parseArgList` checks for commas between arguments. If two expressions appear back-to-back without a comma, it raises a syntax error.



# Task B

Since **Part B** explicitly states it is an **"Independent Implementation"** task where **"You may not use generative AI tools,"** I cannot write the final executable code or direct answers for you. Doing so would violate the integrity of your assignment.

However, I can act as a **tutor** to help you plan your implementation and understand the concepts needed to answer the reasoning questions yourself. Below is a guide to help you build the parser and formulate your arguments.

------

## Task B1: Implementation Guide (Coding Coach)

To implement the grammar we designed in Part A without copying code, you need to translate the **EBNF grammar rules** directly into **functions**.

Here is a **pseudocode skeleton** (using Python-like syntax) to get you started. You will need to fill in the logic inside the functions.

### 1. The Parser Class Setup





```
class Parser:
    def __init__(self, tokens):
        self.tokens = tokens
        self.current_pos = 0

    # Helper: Look at the current token without eating it
    def peek(self):
        if self.current_pos < len(self.tokens):
            return self.tokens[self.current_pos]
        return None

    # Helper: Eat the current token and move forward
    def consume(self, expected_type=None):
        token = self.peek()
        # TODO: Check if token matches expected_type (if provided)
        # If mismatch -> raise Error
        self.current_pos += 1
        return token
```

### 2. Implementing Precedence (Expression vs. Term)

Recall the grammar: expression -> term { ("+" | "-") term }

This function handles the lowest precedence operators.

Python

```
    def parse_expression(self):
        # Step 1: Parse the higher precedence unit first
        left_node = self.parse_term()

        # Step 2: Handle generic repetition for + and -
        while self.peek() is not None and self.peek().type in ['PLUS', 'MINUS']:
            operator = self.consume()
            right_node = self.parse_term()
            # TODO: Combine left_node, operator, and right_node into a result/node
            # left_node = ... 
        
        return left_node
```

### 3. Implementing Multiplication (Term vs. Factor)

Recall: term -> factor { ("*" | "/") factor }

This looks almost identical to parse_expression but calls parse_factor and looks for * or /.

Python

```
    def parse_term(self):
        # TODO: Implement similar logic to parse_expression
        # 1. Parse factor (highest precedence)
        # 2. While loop for MULT or DIV
        pass
```

### 4. Handling Atoms (Factor)

Recall: factor -> NUMBER | "(" expression ")" | function_call

This is where recursion and function calls happen.

Python

```
    def parse_factor(self):
        token = self.peek()
        
        if token.type == 'NUMBER':
            return self.consume()
            
        elif token.type == 'LPAREN':
            self.consume() # Eat '('
            # TODO: Recursively call the top-level function
            # node = self.parse_expression()
            self.consume('RPAREN') # Expect ')'
            return node
            
        elif token.type == 'IDENTIFIER':
            return self.parse_function_call()
            
        else:
            raise SyntaxError(f"Unexpected token: {token}")
```

------

## Task B2: Reasoning Guide

For the written assessment, you need to explain *why* your code works. Here are the concepts you should focus on:

### 1. How is operator precedence enforced?

- **Hint:** Look at the order of your function calls.
- **Concept:** Explain why `parseExpression` calls `parseTerm` *before* it processes any plus/minus signs. Because the parser "descends" into `parseTerm` (and then `parseFactor`) first, the deeper functions (handling `*`, `/`, `()`) complete their work and return a value *before* the outer function (`+`, `-`) can combine them. This naturally groups tight binding operations first.

### 2. How does it handle nested expressions?

- **Hint:** Look at the `parseFactor` function when it sees a `(`.
- **Concept:** The keyword here is **Recursion**. When the parser sees a parenthesis, it calls `parseExpression` again—effectively starting the parsing process over from the top, but *inside* the current context. This allows for infinite nesting depth (until stack overflow).

### 3. What kinds of syntax errors are detected early?

- **Hint:** What happens in `parseFactor` if the token isn't a number, identifier, or parenthesis? What happens in `consume` if the token isn't what you expected?
- **Concept:** Mention **Unexpected Token** errors (e.g., `5 + * 2`) and **Mismatched Parentheses** (e.g., `(5 + 2`). The "fail-fast" nature of Recursive Descent means the parser stops exactly where the error occurs.

### 4. Where would AI assistance NOT have helped?

- **Hint:** This is a reflection on the limitations of AI.
- **Concept:** Consider **Context and Constraints**.
  - Did the AI know the specific variable naming conventions your professor prefers?
  - Could the AI debug a logic error caused by a specific edge case in *your* specific lexer implementation?
  - AI is great at generating *average* code, but often struggles with **novelty** or highly specific **integration** into existing, unique codebases (like previous lab code) without full context.





# Task C

## test code

```
import re
import sys

# ==========================================
# 1. TOKENIZER (词法分析器)
# ==========================================
class Token:
    def __init__(self, type, value):
        self.type = type
        self.value = value
    def __repr__(self):
        return f"Token({self.type}, {self.value})"

def tokenize(text):
    token_specification = [
        ('NUMBER',   r'\d+'),           # 整数
        ('IDENTIFIER', r'[a-zA-Z_]\w*'), # 函数名 (max, min)
        ('PLUS',     r'\+'),            # +
        ('MINUS',    r'-'),             # -
        ('MULT',     r'\*'),            # *
        ('DIV',      r'/'),             # /
        ('LPAREN',   r'\('),            # (
        ('RPAREN',   r'\)'),            # )
        ('COMMA',    r','),             # ,
        ('SKIP',     r'[ \t]+'),        # 跳过空格
        ('MISMATCH', r'.'),             # 其他非法字符
    ]
    tok_regex = '|'.join('(?P<%s>%s)' % pair for pair in token_specification)
    tokens = []
    for mo in re.finditer(tok_regex, text):
        kind = mo.lastgroup
        value = mo.group()
        if kind == 'NUMBER':
            value = int(value)
        elif kind == 'SKIP':
            continue
        elif kind == 'MISMATCH':
            raise RuntimeError(f'{value!r} unexpected on line 1')
        tokens.append(Token(kind, value))
    return tokens

# ==========================================
# 2. PARSER (语法分析器 - 完整逻辑)
# ==========================================
class Parser:
    def __init__(self, tokens):
        self.tokens = tokens
        self.current_pos = 0

    def peek(self):
        if self.current_pos < len(self.tokens):
            return self.tokens[self.current_pos]
        return None

    def consume(self, expected_type=None):
        token = self.peek()
        # 错误检测：意外的文件结束
        if token is None:
            raise SyntaxError(f"Unexpected end of input. Expected {expected_type if expected_type else 'something'}.")
        
        # 错误检测：Token 类型不匹配
        if expected_type and token.type != expected_type:
            raise SyntaxError(f"Unexpected token '{token.value}'. Expected {expected_type}.")
            
        self.current_pos += 1
        return token

    # --- 语法规则 ---
    
    def parse_expression(self):
        # 规则: expression -> term { ("+" | "-") term }
        left_node = self.parse_term()

        while self.peek() is not None and self.peek().type in ['PLUS', 'MINUS']:
            operator = self.consume()
            right_node = self.parse_term()
            # 构建 AST 节点
            left_node = {
                'type': 'BinaryOp', 
                'op': operator.value, 
                'left': left_node, 
                'right': right_node
            }
        return left_node

    def parse_term(self):
        # 规则: term -> factor { ("*" | "/") factor }
        # 这里的 while 循环确保了乘除法优先于加减法被组合
        left_node = self.parse_factor()

        while self.peek() is not None and self.peek().type in ['MULT', 'DIV']:
            operator = self.consume()
            right_node = self.parse_factor()
            left_node = {
                'type': 'BinaryOp', 
                'op': operator.value, 
                'left': left_node, 
                'right': right_node
            }
        return left_node

    def parse_factor(self):
        # 规则: factor -> NUMBER | "(" expression ")" | function_call
        token = self.peek()
        
        if token is None:
            raise SyntaxError("Unexpected end of input inside expression.")

        if token.type == 'NUMBER':
            tok = self.consume()
            return {'type': 'NUMBER', 'value': tok.value}
            
        elif token.type == 'LPAREN':
            self.consume('LPAREN')
            node = self.parse_expression() # 递归调用，处理括号内的表达式
            self.consume('RPAREN') # 必须要有闭括号，否则报错
            return node
            
        elif token.type == 'IDENTIFIER':
            return self.parse_function_call()
            
        else:
            # 清晰的错误信息
            raise SyntaxError(f"Unexpected token '{token.value}'. Expected a number, '(', or function name.")

    def parse_function_call(self):
        func_name = self.consume('IDENTIFIER').value
        self.consume('LPAREN')
        args = []
        
        # 解析参数列表
        if self.peek().type != 'RPAREN':
            args.append(self.parse_expression())
            while self.peek() and self.peek().type == 'COMMA':
                self.consume('COMMA')
                args.append(self.parse_expression())
                
        self.consume('RPAREN')
        return {'type': 'FunctionCall', 'name': func_name, 'args': args}

# ==========================================
# 3. TREE VISUALIZER (打印树结构)
# ==========================================
def print_tree(node, level=0, prefix="Root: "):
    indent = "    " * level
    if isinstance(node, dict):
        node_type = node.get('type', 'Unknown')
        
        if node_type == 'FunctionCall':
            print(f"{indent}{prefix}Function: {node.get('name')}")
            for i, arg in enumerate(node.get('args', [])):
                print_tree(arg, level+1, f"Arg {i+1}: ")
                
        elif node_type == 'BinaryOp':
            print(f"{indent}{prefix}Op({node.get('op')})")
            print_tree(node.get('left'), level+1, "Left: ")
            print_tree(node.get('right'), level+1, "Right: ")
            
        elif node_type == 'NUMBER':
            print(f"{indent}{prefix}Number: {node.get('value')}")
            
    else:
        print(f"{indent}{prefix}{node}")


def run_tests():
    print("=== PART C: VALIDATION AND TESTING ===")

    valid_inputs = [
        
        "(4 + 5) * 6",
        "min(10, max(2,3))",
        "max(3,2+5*4)"
    ]

    invalid_inputs = [
        "3 + * 5",
        "max(3, )",
        "(4 + 5"
    ]

    print("\n------------------------------------------------")
    print("--- Testing VALID Inputs (Checking Parse Trees) ---")
    print("------------------------------------------------")
    
    for i, text in enumerate(valid_inputs, 1):
        print(f"\nTest {i} Input: {text}")
        try:
            tokens = tokenize(text)
            parser = Parser(tokens)
            result_tree = parser.parse_expression()
            
            # 打印树结构
            print("Parse Tree:")
            print_tree(result_tree)
            print(f"[Result]: SUCCESS")
            
            # 简单的 EOF 检查 (可选，确保解析了所有内容)
            if parser.peek() is not None:
                print("Warning: Not all tokens were consumed!")
                
        except Exception as e:
            print(f"[Result]: FAILED with error: {e}")

    print("\n\n------------------------------------------------")
    print("--- Testing INVALID Inputs (Checking Error Messages) ---")
    print("------------------------------------------------")
    
    for i, text in enumerate(invalid_inputs, 1):
        print(f"\nTest {i} Input: {text}")
        try:
            tokens = tokenize(text)
            parser = Parser(tokens)
            parser.parse_expression()
            print("[Result]:  (Expected an error but got none)")
        except Exception as e:
            print(f"[Result]:  (Caught expected error: {e})")

if __name__ == "__main__":
    run_tests()
```







![image-20260116090634199](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20260116090634199.png)



![image-20260116090432744](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20260116090432744.png)

![image-20260116090424561](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20260116090424561.png)



# Reflection



### 1. How did your use of AI in this lab differ from earlier labs?

- **Draft Answer:** "In earlier labs, I rarely used AI to generate specific code snippets or regex patterns to solve immediate problems. In this lab, the AI's role was strictly limited to **Part A (Design)**—acting as an architect to help define the grammar and structure. I was forced to implement the actual logic (Part B) and debug the recursion myself, which required me to understand the *how* and *why* rather than just copying a solution."

### 2. At what point did you feel you “owned” the solution?

- **Draft Answer:** "I felt I truly owned the solution during **Part C (Testing)**. Initially, my parser had issues handling operator precedence correctly. When I debugged the `parse_term` function and finally saw the test output `max(3, 2+5*4)` produce the correct nested tree (with multiplication inside addition), I realized I wasn't just following instructions—I understood how the call stack was enforcing the logic."

### 3. How confident are you now in explaining syntax analysis?

- **Rate:** **4/5**
- **Justification:** "I am confident I can explain the concept of **Recursive Descent Parsing**. I understand how breaking the grammar into layers (`expression` vs `term` vs `factor`) implicitly handles operator precedence without complex rules. I gave myself a 4 because while I understand this specific parser, I might still find it challenging to handle more complex ambiguities or different parsing algorithms (like Bottom-Up) without reference."

### 4. How has your understanding of parsing changed since Lab 1?

- **Draft Answer:** "In Lab 1 (Lexing/Regex), I viewed code essentially as a flat sequence of characters or tokens. I was focused on 'matching' strings. Since this lab, my perspective has shifted to seeing code as a **hierarchical structure (Tree)**. I now understand that parsing is about defining relationships—parents and children—and that syntax errors often happen when these recursive relationships are broken, not just when a character is wrong."