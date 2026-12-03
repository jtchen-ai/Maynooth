# PartB

## Task1



### Bug

Based on the provided code and lab context, here are the known issues with the parser:

1. **Incomplete Operator Support:** The parser processes addition (`+`) and multiplication (`*`) but ignores subtraction (`-`) and division (`/`). This limits the parser to a subset of standard arithmetic, causing it to fail or raise errors on valid expressions containing these standard operators.

   

   

2. **Missing Input Bounds Checks:** The `parse_factor` method attempts to access `self.tokens[self.current_token]` immediately without verifying if `self.current_token` is within the valid range of the list. If the input ends unexpectedly (e.g., `3 +`), this will cause a program crash (`IndexError`) rather than a handled `SyntaxError`.

   

   

3. **Failure to Validate End-of-Input:** The parser does not verify that the entire token stream is consumed after `parse_expression` completes. This means invalid inputs with trailing garbage (e.g., `3 + 5 )` or `3 + 5 5`) are technically "accepted" as valid partial parses, rather than being rejected as malformed.

   

   





### 







# PartC



## Runcode

![image-20260109091651864](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20260109091651864.png)

## Bug



Based on code logic and test results, the following three primary issues were identified:

#### Issue 1: Lack of Error Location Information (Unexpected Behavior / Error Handling)

- **Symptom**: When a `SyntaxError` is thrown, the error message is extremely brief (e.g., “Invalid syntax”).
- **Analysis**: Users cannot determine the exact token number where the error occurred or its position within the original string.
- **Improvement Suggestion**: Exceptions should include the index value of `current_token`. Ideally, `tokens` should contain line or column information to display error messages like “Error at column 5”.

#### Issue 2: Missing Features - No Support for Subtraction and Division

- **Symptom**: The code explicitly checks for `+` and `*`:
  - `if ... == ‘+’:`
  - `if ... == ‘*’:`
- **Analysis**: If input is `3 - 2` or `4 / 2`, the parser either halts parsing due to unrecognized operators or throws a Syntax Error (depending on where it encounters them). Current logic completely ignores subtraction (`-`) and division (`/`), rendering it an incomplete arithmetic parser.

#### Issue 3: Failure to Check for Complete Input Consumption (Incorrect Parsing / Unexpected Behavior)

- **Symptom**: The parser starts from `parse_expression` and returns once a complete expression tree is constructed.
- **Test Case**: If the input is `3 + 5 100`(with an extra number at the end).
- **Result**: The parser parses `3 + 5` and returns successfully, **ignoring** the subsequent `100`. This is incorrect for a compiler or interpreter, as `3 + 5 100` should be a syntax error.
- **Suggested Improvement**: At the top level of the call, `self.current_token == len(self.tokens)` must be checked to ensure all input is processed correctly.





# Part D: Task 2 – AI-Assisted Debugging 



## Explain

Hello! Based on the Python code and test cases you provided, I'll address each of your questions in turn.

This code is actually quite well-written, with the core logic being correct. However, it does fall into some common pitfalls of recursive descent parsers (like the “partial parsing” issue).

Here are detailed answers to each point:

### 1. Why does this parser accept invalid expressions (e.g., `3 + * 5` or `3 + 5 )`)?

Actually, for `3 + * 5`, your code does raise an error (which is good).

If you run your `tokens_4`, the program throws a `SyntaxError` because `parse_factor` expects a number but encounters an asterisk `*`.

However, it will “incorrectly accept” inputs like 3 + 5 ).

The reason lies in **“partial parsing”**.

- **Symptom**: The parser reads `3`, processes `+`, reads `5`, and successfully constructs the tree `3+5`. At this point, the function returns the result.
- **Issue**: The parser does not check for “any remaining garbage characters afterward.” For `3 + 5 )`, it parses `5` and exits satisfied, completely ignoring the extra `)`.
- **Solution**: You need an “entry function” to check if all tokens have been consumed.

Python

```
# Fix: Check if end of tokens is reached after calling parse_expression
def parse(self):
    node = self.parse_expression()
```

​    

```
if self.current_token < len(self.tokens):
        raise SyntaxError(“Unexpected token remaining (partial parsing error)”)
    return node
```

### 2. How should “operator precedence” be implemented in a top-down recursive parser?

Operator precedence is achieved through the **call stack hierarchy**. The structure in your code already achieves this: 

- **Level 1 (Lowest Priority `+ -`)**: Handled by `parse_expression`. Controls the outermost addition and subtraction.
- **Level 2 (Medium Priority `\* /`)**: Handled by `parse_term`. Controls intermediate multiplication and division.
- **Level 3 (Highest Priority `()` and Numbers)**: Handled by `parse_factor`.

**Principle**: Because `parse_expression` must call `parse_term` before handling `+`. This forces the parser to first descend deeper to complete multiplication (combining into a node), then ascend to perform addition. This is why `4 + 5 * 6` is parsed as `4 + (5 * 6)`.

### 3. How to safely add subtraction and division?

You need to modify the condition of the `while` loop to recognize operators at the same level.

- **Subtraction (`-`)**: Same level as addition; add it in `parse_expression`.
- **Division (`/`)**: Same level as multiplication; add it in `parse_term`.

**Safety Note**: Division is absolutely safe during the parsing phase (when building the AST tree). You only need to worry about “division by zero” errors when you **evaluate** the tree's result.

### 4. How to detect syntax errors earlier?

The current detection mechanism primarily occurs in the `else` branch of `parse_factor`. To detect errors earlier or more precisely, you can strengthen detection in the following areas:

1. Expectation Check: In parse_expression or parse_term, if an operator (e.g., +) is detected, the right-hand node must be successfully parsed immediately afterward. If parsing the right side fails (e.g., no value follows `3 +`), explicitly raise the error “Unexpected end of input after operator”.
2. Bracket Matching: You've already implemented solid detection in parse_factor (`if ... == ‘)’: else: raise).

### 5. Why does the parser fail on nested brackets?

Based on the code you provided, `3 + (2 * 5)` actually parses correctly.

If your parser fails on certain nested brackets, it's usually due to one of two reasons:

1. **Recursive call error**: When processing `(`, you must recursively call the top-level `parse_expression()` instead of `parse_term()`. Your code is correct (calling `parse_expression`).
2. **Right parenthesis consumption logic**: After processing the contents inside the parentheses, you **must manually consume the right parenthesis `)**. Your code is also correct (`self.current_token += 1`).

*If you encounter failures, check whether you omitted `)` in the Token definition or forgot to check for `)` after returning from recursion.*

### 6. How do I fix operator precedence so multiplication takes precedence over addition?

**Good news: Your code already implements this correctly!**





```
def parse_expression(self)
```

```
node = self.parse_term()  # <--- Here!
    while ... ‘+’ ...:
        # ...
```

When parsing `Expression`(addition layer), the first step is to call `Term`(multiplication layer). This means the parser “greedily” combines all multiplications first, turning them into a single node, before handling addition. This is the correct implementation.

### 7. How to add subtraction and division support to the parser? (Code implementation)

Below is the complete code example incorporating all optimizations (including division, subtraction, and partial parsing checks to prevent invalid expressions):

```
class Parser:
    def __init__(self, tokens):
        self.tokens = tokens
        self.current_token = 0

    def parse(self):
        node = self.parse_expression()
        if self.current_token < len(self.tokens):
            raise SyntaxError(f"Unexpected token at position {self.current_token}")
        return node

    def parse_expression(self):
        node = self.parse_term()
        while self.current_token < len(self.tokens) and \
              self.tokens[self.current_token][0] == 'OPERATOR' and \
              self.tokens[self.current_token][1] in ('+', '-'):
            operator = self.tokens[self.current_token][1]
            self.current_token += 1
            right_node = self.parse_term()
            node = ('Expression', node, operator, right_node)
        return node

    def parse_term(self):
        node = self.parse_factor()
        while self.current_token < len(self.tokens) and \
              self.tokens[self.current_token][0] == 'OPERATOR' and \
              self.tokens[self.current_token][1] in ('*', '/'):
            operator = self.tokens[self.current_token][1]
            self.current_token += 1
            right_node = self.parse_factor()
            node = ('Term', node, operator, right_node)
        return node

    def parse_factor(self):
        if self.current_token >= len(self.tokens):
            raise SyntaxError("Unexpected end of input")

        token_type, token_value = self.tokens[self.current_token]
        
        if token_type == 'NUMBER':
            self.current_token += 1
            return ('Factor', token_value)
        elif token_type == 'PUNCTUATION' and token_value == '(':
            self.current_token += 1
            node = self.parse_expression()
            
            if self.current_token < len(self.tokens) and \
               self.tokens[self.current_token][1] == ')':
                self.current_token += 1
                return node
            else:
                raise SyntaxError("Expected closing parenthesis")
        else:
            raise SyntaxError(f"Invalid syntax at token: {token_value}")
```







## Change



### **Key Improvements Explained**

1. **Added `parse()` method (The "Driver"):**
   - *Why?* The previous code would accept invalid inputs like `3 + 5 )` because it would parse `3 + 5` and stop, ignoring the trailing `)`.
   - *Fix:* This new method runs the parser and then **checks if there are any tokens left**. If tokens remain, it raises an error.
2. **Updated `parse_expression` (Low Precedence):**
   - *Why?* To support Subtraction (`-`).
   - *Fix:* Changed the loop to check for **both** `+` and `-`. Since `parse_expression` calls `parse_term` first, it ensures addition/subtraction happens *after* multiplication/division (respecting precedence).
3. **Updated `parse_term` (High Precedence):**
   - *Why?* To support Division (`/`).
   - *Fix:* Changed the loop to check for **both** `*` and `/`.
4. **Handling Parentheses:**
   - The logic in `parse_factor` handles nesting automatically because when it sees a `(`, it calls `parse_expression()` (the top-level function). This allows the parser to reset its precedence logic for the content inside the brackets.

------

### **Improved Code**



```
class Parser:
    def __init__(self, tokens):
        self.tokens = tokens
        self.current_token = 0

    # --- IMPROVEMENT 1: MAIN ENTRY POINT ---
    def parse(self):
        """
        Main entry point for the parser.
        It ensures the ENTIRE input is consumed.
        """
        # Start parsing the expression (Top of the AST)
        node = self.parse_expression()
        
        # IMPROVEMENT 4: PREVENT INVALID EXPRESSIONS
        # Check if there are unconsumed tokens left (e.g., "3 + 5 )")
        if self.current_token < len(self.tokens):
            current_val = self.tokens[self.current_token]
            raise SyntaxError(f"Unexpected token remaining at end: {current_val}. Did you forget an operator?")
            
        return node

    def parse_expression(self):
        """
        Handles Lowest Precedence: Addition (+) and Subtraction (-)
        """
        # Call parse_term first to ensure Multiplication/Division happen BEFORE Addition/Subtraction
        node = self.parse_term()

        # IMPROVEMENT 2: ADDED SUBTRACTION SUPPORT
        while self.current_token < len(self.tokens) and \
              self.tokens[self.current_token][0] == 'OPERATOR' and \
              self.tokens[self.current_token][1] in ('+', '-'): # Check for both + and -
            
            operator = self.tokens[self.current_token][1]
            self.current_token += 1
            
            right_node = self.parse_term()
            node = ('Expression', node, operator, right_node)
            
        return node

    def parse_term(self):
        """
        Handles Medium Precedence: Multiplication (*) and Division (/)
        """
        # Call parse_factor first to handle Numbers and Parentheses
        node = self.parse_factor()

        # IMPROVEMENT 2 & 3: ADDED DIVISION SUPPORT & PRECEDENCE
        while self.current_token < len(self.tokens) and \
              self.tokens[self.current_token][0] == 'OPERATOR' and \
              self.tokens[self.current_token][1] in ('*', '/'): # Check for both * and /
            
            operator = self.tokens[self.current_token][1]
            self.current_token += 1
            
            right_node = self.parse_factor()
            node = ('Term', node, operator, right_node)
            
        return node

    def parse_factor(self):
        """
        Handles Highest Precedence: Numbers and Parentheses ( )
        """
        # IMPROVEMENT 4: CHECK FOR UNEXPECTED END OF INPUT
        if self.current_token >= len(self.tokens):
            raise SyntaxError("Unexpected end of input. Expected a Number or '('.")

        token_type, token_value = self.tokens[self.current_token]
        
        if token_type == 'NUMBER':
            self.current_token += 1
            return ('Factor', token_value)
            
        # IMPROVEMENT 1: PARENTHESES HANDLING
        elif token_type == 'PUNCTUATION' and token_value == '(':
            self.current_token += 1
            
            # Recursively call the top-level expression to handle nested logic
            node = self.parse_expression()
            
            # Check for the closing parenthesis
            if self.current_token < len(self.tokens) and \
               self.tokens[self.current_token][0] == 'PUNCTUATION' and \
               self.tokens[self.current_token][1] == ')':
                self.current_token += 1
                return node # Return the inner node directly
            else:
                raise SyntaxError("Missing closing parenthesis ')'")
        
        else:
            raise SyntaxError(f"Invalid syntax. Unexpected token: {token_value}")

# --- Test Runner ---
def run_test(expression_str, tokens):
    print(f"Testing: {expression_str}")
    parser = Parser(tokens)
    try:
        # We now call .parse() instead of .parse_expression()
        # to ensure strict error checking
        result = parser.parse()
        print(f"  Result: Success -> {result}")
    except Exception as e:
        print(f"  Result: Error -> {e}")
    print("-" * 30)

# --- Test Data ---

# 1. Valid: Subtraction (New Feature) -> 10 - 4
tokens_sub = [('NUMBER', 10), ('OPERATOR', '-'), ('NUMBER', 4)]

# 2. Valid: Division (New Feature) -> 8 / 2
tokens_div = [('NUMBER', 8), ('OPERATOR', '/'), ('NUMBER', 2)]

# 3. Valid: Precedence (Mixed) -> 3 + 10 / 2
# Expected: 10/2 happens first because it's in parse_term
tokens_mix = [('NUMBER', 3), ('OPERATOR', '+'), ('NUMBER', 10), ('OPERATOR', '/'), ('NUMBER', 2)]

# 4. Valid: Nested Parentheses -> 2 * ((3 + 5) / 2)
tokens_nested = [
    ('NUMBER', 2), ('OPERATOR', '*'), ('PUNCTUATION', '('), 
    ('PUNCTUATION', '('), ('NUMBER', 3), ('OPERATOR', '+'), ('NUMBER', 5), ('PUNCTUATION', ')'),
    ('OPERATOR', '/'), ('NUMBER', 2), ('PUNCTUATION', ')')
]

# 5. Invalid: Trailing Token -> 3 + 5 )
tokens_fail = [('NUMBER', 3), ('OPERATOR', '+'), ('NUMBER', 5), ('PUNCTUATION', ')')]

print("--- Step 2: Improved Parser Tests ---\n")
run_test("10 - 4", tokens_sub)
run_test("8 / 2", tokens_div)
run_test("3 + 10 / 2", tokens_mix)
run_test("2 * ((3 + 5) / 2)", tokens_nested)
run_test("3 + 5 ) (Should Fail)", tokens_fail)
```





# Part E: Task 3 – Validate Your Solution

![image-20260109093309242](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20260109093309242.png)

#### **Valid Expressions**

1. **`3 + (2 \* 5)`**:
   - The parser sees `+`, calls `parse_term`, which calls `parse_factor`.
   - `parse_factor` detects `(`, resets precedence by calling `parse_expression`.
   - **Result**: The AST correctly nests `(2 * 5)` deeper than the `+`.
2. **`10 + 3 \* (2 + 5)`**:
   - `parse_expression` handles `10 + ...`.
   - `parse_term` handles `3 * ...`.
   - The parentheses `(2 + 5)` are evaluated first due to `parse_factor`.
   - **Result**: Multiplication binds tighter than addition, but Parentheses bind tighter than everything.
3. **`5 \* (3 + 2) - 4`**:
   - This tests the new **Subtraction** logic.
   - The parser builds the multiplication tree `5 * (3+2)` first.
   - Then, `parse_expression` sees the `-` and adds it to the tree as `('Expression', [Left Tree], '-', 4)`.

#### **Invalid Expressions**

1. **`3 + \* 5`**:
   - `parse_expression` consumes `3` and `+`.
   - It expects a term, so it calls `parse_factor`.
   - `parse_factor` looks at the next token `*`. It expects a `NUMBER` or `(`, but finds `OPERATOR`.
   - **Result**: Raises `Invalid syntax`.
2. **`3 + (2 + 5`** and **`(3 + 5`**:
   - `parse_factor` consumes `(`.
   - It successfully parses the inside `3 + 5`.
   - It then checks for the mandatory closing `)`.
   - It hits the end of the list (None/Index Error) or sees that the list length is reached.
   - **Result**: Raises `Missing closing parenthesis ')'`

# Part F: Reflection (Required)

Here are the responses for Part F, based on the work we did together to debug and improve your parser.

### Part F: Reflection

1. **How did you use AI in this task?**

I used AI as a code reviewer and debugger to identify logic gaps in my recursive descent parser. Specifically, I asked the AI to explain why my parser was failing to detect invalid expressions (like 3 + 5 )) and how to correctly implement operator precedence for new operators (subtraction and division). The AI provided specific code patterns, such as adding a parse() entry point to enforce full token consumption and modifying while loops to handle multiple operators at the same precedence level.

2. **What was the most useful thing about working with AI for syntax analysis?**

The most useful insight was the explanation of "Partial Parsing." I was confused why inputs like 3 + 5 ) were considered "valid" by my code. The AI explained that my parser was correctly processing 3 + 5 but ignoring the trailing garbage because I lacked a check for unconsumed tokens. The suggestion to create a specific "Driver" function to check if current_token < len(tokens) was the most helpful fix because it immediately solved multiple validation errors.

3. **What challenges did you encounter while debugging the parser with AI?**

A challenge I encountered was understanding where exactly to place the new logic for subtraction and division. Initially, I wasn't sure if I needed new functions (e.g., parse_subtraction). The AI clarified that subtraction belongs in the existing parse_expression (alongside addition) because they share precedence, while division belongs in parse_term. I resolved this by carefully implementing the in ('+', '-') logic check within the existing loops rather than creating redundant functions.

4. **Did working with AI change your understanding of parsing or syntax analysis?**

Yes, it significantly improved my understanding of Operator Precedence. Before, I thought precedence required complex rules or weights. Working with the AI helped me realize that precedence is implicitly handled by the call stack—functions for lower-priority operators (like +) call functions for higher-priority operators (like *) before processing their own logic. This visualization of the parser "diving" into the most important operations first made the concept of Abstract Syntax Trees (AST) much clearer.

5. **How confident are you now in explaining syntax analysis?**

Rating: 4 (Confident).

I feel capable of explaining the core concepts of recursive descent parsing, specifically how function hierarchy dictates execution order and how to build a basic AST. I understand why we need separate functions for Expression, Term, and Factor. I am rating myself a 4 instead of 5 because while I can handle standard arithmetic parsing, I might still find it challenging to implement more complex grammar rules (like right-associative operators such as exponentiation) without referencing documentation.