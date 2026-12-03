# _





# Task1



### 1. Introduction to Lexical Analysis

**Role in a Compiler** Lexical analysis, also known as **scanning**, is the first phase of compilation. Its primary role is to read the source program as a stream of characters and convert it into a stream of **tokens**. A token is an abstract symbol representing a syntactic category (such as a keyword or identifier) and often includes an optional attribute value (like the actual value of a number).

The lexical analyzer performs several critical tasks:

- **Tokenization:** It partitions the input string into substrings called **lexemes** and identifies the token class for each lexeme. For example, the lexical analyzer identifies that a specific sequence of characters matches the pattern for an `IDENTIFIER` or a `KEYWORD`.
- **Cleaning Input:** It typically removes "uninteresting" elements that do not contribute to parsing, such as **whitespace** (blanks, tabs, newlines) and **comments**.
- **Interface with Parser:** It works closely with the parser, providing the next token upon request (via a command like `getNextToken`). While the lexical analyzer handles the structure of words (lexemes), the parser handles the grammatical structure of the program (syntax trees).

**Common Challenges** Lexical analysis faces several implementation issues:

- **Lookahead:** The scanner often needs to look ahead at the next characters to determine where one token ends and the next begins. For example, seeing the character `i` is not enough to decide if the token is the variable `i` or the keyword `if`; the scanner must check the subsequent character. Similarly, it must distinguish between the assignment operator `=` and the equality operator `==`.
- **Ambiguities:** Certain languages present ambiguities where the role of a character sequence is not immediately clear. For instance, in C++, the syntax `Foo<Bar>` uses the greater-than symbol, but nested templates like `Foo<Bar<Bazz>>` create a conflict with the stream operator `>>`.
- **Handling Errors:** The scanner must handle **lexical errors**, such as invalid characters (e.g., `@`), malformed tokens (e.g., `3.4.5`), or unterminated strings. Strategies for handling these include "panic mode" (skipping input until a valid token is found), returning an error token, or logging the error.
- **Input Buffering:** Because reading input character-by-character involves expensive I/O operations, lexical analyzers often use **buffer pairs** to load input in blocks. This improves performance and supports the lookahead required to identify token boundaries.

### 2. Lexical Analysis Example

**Tokenisation Example** Consider the following snippet of source code: `if (i == j)` `z = 0;` `else` `z = 1;`

In the raw input, this is just a string of characters including newlines and tabs: `\tif (i == j)\n\t\tz = 0;\n\telse\n\t\tz = 1;`. The lexical analyzer processes this stream to produce a sequence of tokens.

**Identified Tokens:**

- **Keywords:** `if`, `else`.
- **Identifiers:** `i`, `j`, `z`.
- **Relations (Operators):** `==`, `=`.
- **Integers (Numbers):** `0`, `1`.
- **Punctuation:** `(`, `)`, `;`.
- **Whitespace:** The tabs (`\t`) and newlines (`\n`) are recognized but usually discarded.

**Walk-through: Recognizing Tokens with Regular Expressions** Lexical analyzers use **regular expressions (Regex)** to specify the patterns for different tokens. A pattern is a rule describing the set of strings (lexemes) that match a specific token class.

**Step 1: Define Regex for Token Classes** We assign a regular expression to each token type:

- **Keyword:** `'if' + 'else' + ...` (Union of specific strings).
- **Identifier:** `letter (letter + digit)*` (Must start with a letter, followed by letters or digits).
- **Number:** `digit+` (One or more digits).
- **Whitespace:** `[ \t\n]+` (Sequence of spaces, tabs, or newlines).

**Step 2: Matching Algorithm** To recognize tokens in the input stream (e.g., `x1...xn`), the lexical analyzer follows this algorithmic approach:

1. **Check Prefix:** The analyzer checks if a prefix of the input matches any of the defined regular expressions.
2. **Maximal Munch (Resolving Ambiguity 1):** If the input matches a regular expression at multiple lengths (e.g., `i` matches *Identifier* and `if` matches *Keyword*), the analyzer applies the rule of **longest match**. It picks the longest possible string that forms a valid token.
3. **Rule Priority (Resolving Ambiguity 2):** If a string matches multiple token types (e.g., `if` matches both the *Keyword* regex and the *Identifier* regex), the analyzer applies the rule listed first. Typically, keywords are listed before identifiers to ensure they are recognized correctly.
4. **Repeat:** Once a token is identified (e.g., `if`), that substring is removed from the input, and the process repeats for the next section of the string.



# Task2



## part1

### 1. Identify and explain what the lexer can do

This partially implemented lexer is a simple **scanner** that reads a string of source code and converts it into a stream of **tokens**.

- **Token Recognition:** It can recognize and classify five specific types of tokens based on the Regular Expressions defined in `TOKEN_SPEC`:
  - **Keywords:** `if`, `else`, `while`, `return`. It uses `\b` (word boundaries) to ensure these are matched as distinct words (e.g., distinguishing `if` from `ifVariable`).
  - **Identifiers:** Variable or function names starting with a letter or underscore, followed by letters, digits, or underscores (e.g., `count`, `_var1`).
  - **Integers:** Sequences of digits (e.g., `10`, `5`).
  - **Operators:** Single-character arithmetic and assignment operators: `+`, `-`, `*`, `/`, `=`.
  - **Symbols:** Structural delimiters: `(`, `)`, `{`, `}`, `;`.
- **Whitespace Handling:** It identifies whitespace (spaces, tabs) via the regex `\s+` and actively discards it, preventing it from appearing in the final token list.
- **Basic Iteration:** It iterates through the input string using a `position` pointer. For every position, it checks the regex patterns in order. If a match is found, it creates a token (unless it's whitespace), advances the position pointer by the length of the match, and repeats the process.





### 2. Identify and explain all the problems with the lexer

There are several critical flaws in the implementation:

1. **Incorrect Handling of Multi-Character Operators (`==`, `<=`, etc.):** The lexer only defines the `OPERATOR` pattern as single characters: `[+\-*/=]`. It lacks support for multi-character operators like `==` (equality).
   - **Result:** The input `==` will be tokenized as two separate assignment operators: `('OPERATOR', '=')`, `('OPERATOR', '=')`. This changes the meaning of the code from a comparison to two assignments.
2. **No Support for Comments:** The `TOKEN_SPEC` does not contain a pattern for comments (e.g., `//` or `/* ... */`).
   - **Result:** The lexer attempts to tokenize the content of comments as if it were code. For example, `// count` would be tokenized as `OPERATOR(/)`, `OPERATOR(/)`, `WHITESPACE`, `IDENTIFIER(count)`. This produces "garbage" tokens that will confuse a parser.
3. **No Support for Floating Point Numbers:** The `INTEGER` pattern is strictly `\d+`.
   - **Result:** Input like `3.14` will tokenize `3` as an integer, but then crash on the `.` because `.` is not defined in any pattern (it is not an operator or symbol in the spec).
4. **Crash on Unknown Characters (No Error Recovery):** The lexer raises a `RuntimeError` immediately upon encountering a character that doesn't match any pattern (e.g., `@`, `.`, `"`). A robust lexer should often log the error and skip the invalid character ("Panic Mode") to continue checking the rest of the file for other errors.
5. The function's indentation and logical hierarchy are problematic.



### 3. Run the code

![image-20251226094543522](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251226094543522.png)

#### example1 

**input**   x = 10 + 5

**output**:[('IDENTIFIER', 'x'), ('OPERATOR', '='), ('INTEGER', '10'), ('OPERATOR', '+'), ('INTEGER', '5')]

#### example2 

**input**   if (x == 10) {  // increment counter  count = count + 1;  } 



**output** :[('KEYWORD', 'if'), ('SYMBOL', '('), ('IDENTIFIER', 'x'), ('OPERATOR', '='), ('OPERATOR', '='), ('INTEGER', '10'), ('SYMBOL', ')'), ('SYMBOL', '{'), ('OPERATOR', '/'), ('OPERATOR', '/'), ('IDENTIFIER', 'increment'), ('IDENTIFIER', 'counter'), ('IDENTIFIER', 'count'), ('OPERATOR', '='), ('IDENTIFIER', 'count'), ('OPERATOR', '+'), ('INTEGER', '1'), ('SYMBOL', ';'), ('SYMBOL', '}')]





#### example3

**white space**

**input**   if (x =  = 10) { 

// increment counter 

/* text */

count = count + 1; 

} 



**output** [('KEYWORD', 'if'), ('SYMBOL', '('), ('IDENTIFIER', 'x'), ('OPERATOR', '='), ('OPERATOR', '='), ('INTEGER', '10'), ('SYMBOL', ')'), ('SYMBOL', '{'), ('OPERATOR', '/'), ('OPERATOR', '/'), ('IDENTIFIER', 'increment'), ('IDENTIFIER', 'counter'), ('OPERATOR', '/'), ('OPERATOR', '*'), ('IDENTIFIER', 'text'), ('OPERATOR', '*'), ('OPERATOR', '/'), ('IDENTIFIER', 'count'), ('OPERATOR', '='), ('IDENTIFIER', 'count'), ('OPERATOR', '+'), ('INTEGER', '1'), ('SYMBOL', ';'), ('SYMBOL', '}')]![image-20251226095720094](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251226095720094.png)



#### example4

**invalid characters (e.g. @, #)** 

**input**   if (x == 10) { 

// increment counter  @

/* text */

count = count + 1; 

} 



**output** ![image-20251226095934383](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251226095934383.png)

#### example5 



**comment**

**input**

if (x == 10) { 

// increment counter 

/* text */

count = count + 1; 

} 

**output **[('KEYWORD', 'if'), ('SYMBOL', '('), ('IDENTIFIER', 'x'), ('OPERATOR', '='), ('OPERATOR', '='), ('INTEGER', '10'), ('SYMBOL', ')'), ('SYMBOL', '{'), ('OPERATOR', '/'), ('OPERATOR', '/'), ('IDENTIFIER', 'increment'), ('IDENTIFIER', 'counter'), ('OPERATOR', '/'), ('OPERATOR', '*'), ('IDENTIFIER', 'text'), ('OPERATOR', '*'), ('OPERATOR', '/'), ('IDENTIFIER', 'count'), ('OPERATOR', '='), ('IDENTIFIER', 'count'), ('OPERATOR', '+'), ('INTEGER', '1'), ('SYMBOL', ';'), ('SYMBOL', '}')]![image-20251226095640064](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251226095640064.png)



#### **e. What kinds of input cause the lexer to behave incorrectly or unexpectedly?**

Based on the provided implementation and `TOKEN_SPEC`, the following categories of input will cause failures or unexpected tokens:

1. **Multi-Character Operators (e.g., `==`, `<=`, `!=`)**
   - **Reason:** The `OPERATOR` regex `r"[+\-*/=]"` only matches single characters.
   - **Behavior:** The lexer splits these into multiple single tokens. For example, `==` becomes two separate assignment tokens (`=`, `=`) rather than a single equality operator. This changes the semantic meaning of the code.
2. **Comments (e.g., `// comment` or `/\* comment \*/`)**
   - **Reason:** There is no regex defined to handle or ignore comments.
   - **Behavior:** The lexer treats comment characters as code. `//` is tokenized as two division operators (`/`, `/`). Words inside the comment (like `increment`) are wrongly tokenized as `IDENTIFIER`s. This generates "garbage" tokens that will likely crash a parser.
3. **Floating Point Numbers (e.g., `3.14`)**
   - **Reason:** The `INTEGER` regex `r"\d+"` does not support decimal points, and `.` is not defined in any other pattern.
   - **Behavior:** The lexer tokenizes the integer part (`3`) correctly but immediately crashes with a `RuntimeError` when it encounters the decimal point `.`.
4. **String Literals (e.g., `"hello world"`)**
   - **Reason:** No pattern is defined for quotation marks or string content.
   - **Behavior:** The lexer crashes with a `RuntimeError` upon encountering the first quote `"`.
5. **Undefined Symbols (e.g., `@`, `#`, `&`, `.`)**
   - **Reason:** The lexer has no error recovery mechanism (like "panic mode") and no pattern for these specific symbols.
   - **Behavior:** The execution halts immediately with a `RuntimeError` instead of logging an error and continuing.
6. **Keywords Embedded in Identifiers (Edge Case)**
   - **Reason:** While the current `KEYWORD` regex uses `\b` to prevent matching `if` inside `ifValue`, incorrect ordering or removal of `\b` in future edits would cause issues because the lexer stops at the first match.
   - **Behavior:** If `\b` were missing, `ifValue` would be tokenized as `KEYWORD(if)` followed by `IDENTIFIER(Value)`, which is incorrect. (Currently, this works, but it is a fragile area for this type of "first-match" lexer).

## part2

### Step 1: Identify Problems 



**1. Why does the lexer fail to recognise certain tokens (like `==`)?** The original lexer fails on `==` because regular expressions are checked sequentially and the pattern for `OPERATOR` was defined strictly as single characters `[+\-*/=]`. The lexer greedily matches the first `=` it sees and consumes it, leaving the second `=` to be matched as a separate token in the next iteration.



**2. Why are some characters silently skipped (or cause crashes)?** In the provided flawed code, if no regex matches the current position, the `match` variable remains `None`. The code then raises a `RuntimeError` immediately. It does not have a mechanism to "skip" or recover from the error (often called "Panic Mode" in compiler theory), meaning one bad character halts the entire process.



**3. What happens when token patterns overlap?** When patterns overlap (e.g., `if` matches both the `KEYWORD` pattern and the `IDENTIFIER` pattern), the lexer uses the rule listed first. In the original code, `KEYWORD` was listed first, which is correct. However, if you had `ifValue`, the lack of proper boundary checks or ordering could cause `if` to be consumed as a keyword, leaving `Value` as an identifier, which is incorrect behavior known as an ambiguity issue

### Step 2: Improve the Lexer

```
import re

# ==========================================
# IMPROVED TOKEN SPECIFICATION
# ==========================================
# Changes made:
# 1. Added STRING, COMMENT_MULTI, and COMMENT_SINGLE.
# 2. Updated OPERATOR to handle multi-char operators (==, !=, etc.).
# 3. Added FLOAT to support decimals.
# 4. ORDER MATTERS: Specific patterns (keywords, comments) must come before 
#    general patterns (identifiers, operators) to avoid incorrect matches.
# ==========================================
TOKEN_SPEC = [
    ("STRING",         r'"(?:\\.|[^"\\])*"'),    # Strings handling escaped quotes
    ("COMMENT_MULTI",  r'/\*[\s\S]*?\*/'),       # Multi-line comments
    ("COMMENT_SINGLE", r'//.*'),                 # Single-line comments
    ("KEYWORD",        r'\b(if|else|while|return|int|float|void)\b'),
    ("FLOAT",          r'\d+\.\d+'),             # Must be before INTEGER
    ("INTEGER",        r'\d+'),
    ("IDENTIFIER",     r'[a-zA-Z_][a-zA-Z0-9_]*'),
    ("OPERATOR",       r'==|!=|<=|>=|[+\-*/=]'), # Multi-char ops before single-char
    ("SYMBOL",         r'[(){};.,]'),
    ("WHITESPACE",     r'\s+'),                  # Whitespace
    ("MISMATCH",       r'.'),                    # Catch-all for invalid chars 
]

# ==========================================
# PERFORMANCE IMPROVEMENT
# ==========================================
# Compiling regexes once outside the loop avoids the overhead of 
# recompiling them for every single token.
COMPILED_TOKENS = [(name, re.compile(pattern)) for name, pattern in TOKEN_SPEC]

def tokenize_improved(code):
    tokens = []
    position = 0
    line_number = 1
    
    while position < len(code):
        match = None
        
        # Iterate through pre-compiled regexes
        for token_type, regex in COMPILED_TOKENS:
            match = regex.match(code, position)
            if match:
                value = match.group(0)
                
                # --------------------------------------
                # LOGIC: WHITESPACE & NEWLINES
                # --------------------------------------
                # We do not generate tokens for whitespace, but we MUST
                # count newlines to track line numbers for error reporting.
                if token_type == "WHITESPACE":
                    line_number += value.count('\n')
                    
                # --------------------------------------
                # LOGIC: COMMENTS
                # --------------------------------------
                # Comments are usually discarded and not sent to the parser[cite: 7, 44].
                # We must also count newlines inside multi-line comments.
                elif token_type == "COMMENT_MULTI":
                    line_number += value.count('\n')
                    # Do not append to tokens list
                
                elif token_type == "COMMENT_SINGLE":
                    # Single line comments act like whitespace; ignore them.
                    pass 

                # --------------------------------------
                # LOGIC: ERROR HANDLING
                # --------------------------------------
                # Instead of crashing, we report the error with the line number.
                elif token_type == "MISMATCH":
                    raise RuntimeError(f"Unexpected character '{value}' on line {line_number}")
                    
                # --------------------------------------
                # LOGIC: VALID TOKENS
                # --------------------------------------
                else:
                    # Append tuple with type, value, and line number
                    tokens.append((token_type, value, line_number))
                
                # Advance position
                position = match.end()
                break
        
        # Safety check: if no pattern matches (should be covered by MISMATCH), break loop
        if not match:
            break
            
    return tokens

# ==========================================
# TESTING THE IMPROVED LEXER
# ==========================================
test_code = """
if (x == 10.5) { 
    // Increment counter
    /* Multi-line
       Comment check */
    val = "string";
    count = count + 1; 
}
"""

try:
    print(f"{'TYPE':<15} {'VALUE':<10} {'LINE':<5}")
    print("-" * 35)
    for token in tokenize_improved(test_code):
        print(f"{token[0]:<15} {token[1]:<10} {token[2]:<5}")
except RuntimeError as e:
    print(e)
```



### Explanation of Changes (Why it works)

1. **Performance (Compile Regexes Once):**

   - **Change:** `re.compile` was moved outside the `tokenize` function loop.

   - **Why:** In the original code, `re.compile` ran inside the `while` loop. If a file had 10,000 tokens, the lexer would re-compile the regular expressions 10,000 times. Moving it out ensures compilation happens only once, significantly speeding up processing.

     

     

2. **Handling Overlaps and Priority (Order of `TOKEN_SPEC`):**

   - **Change:** `FLOAT` is placed before `INTEGER`; `OPERATOR` (multi-char) is updated and carefully ordered; `KEYWORD` is placed before `IDENTIFIER`.

   - **Why:** The lexer uses a "first match" strategy.

     

     

     - If `INTEGER` (`\d+`) is checked before `FLOAT` (`\d+\.\d+`), the input `10.5` would match `10` as an Integer, leaving `.5` to cause a crash.
     - If `=` is matched before `==`, the lexer will mistakenly create two assignment tokens instead of one equality token.

3. **Comments and Whitespace:**

   - **Change:** Added `COMMENT_SINGLE` and `COMMENT_MULTI` regexes. The logic inside the loop explicitly skips adding these to the `tokens` list.

   - **Why:** Lexical analysis typically involves removing "uninteresting" tokens like comments and whitespace so the parser receives a clean stream of meaningful instructions.

     

     

4. **Position Tracking (Line Numbers):**

   - **Change:** Added a `line_number` variable. It increments whenever `WHITESPACE` or `COMMENT_MULTI` containing `\n` is matched.

   - **Why:** The scanner needs to keep track of newline characters to associate line numbers with error messages, helping programmers debug their code.

     

     

5. **Error Handling (No Silent Skips):**

   - **Change:** Added a `MISMATCH` pattern (`.`) at the very end of the list.
   - **Why:** This pattern matches any single character that wasn't caught by previous rules. It allows us to catch invalid characters (like `@`) and raise a descriptive error with a line number, rather than crashing unexpectedly or entering an infinite loop





## part3



#### 1. Valid input  

if (x == 10.5) { 

​    val = "string";
​    count = count + 1; 
}

![image-20251226101448443](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251226101448443.png)

**Analysis of Results:**

**Correct Classification:** * `if` is correctly identified as a **KEYWORD**.

- `10.5` is captured as a single **FLOAT** token (previously would have crashed).
- `==` is captured as a single **OPERATOR** (previously split into two).
- `"string"` is captured as a **STRING** (previously crashed).

#### 2. Input containing comments  



if (x == 10.5) { 
    // Increment counter
    /* Multi-line
       Comment check */
    val = "string";
    count = count + 1; 
}

![image-20251226101242752](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251226101242752.png)



**Analysis of Results:**

- **Correct Classification:** * `if` is correctly identified as a **KEYWORD**.
  - `10.5` is captured as a single **FLOAT** token (previously would have crashed).
  - `==` is captured as a single **OPERATOR** (previously split into two).
  - `"string"` is captured as a **STRING** (previously crashed).
- **Comments Handling:** * The single-line comment `// Increment counter` (Line 3) is completely ignored.
  - The multi-line comment (Lines 4-5) is ignored, but the **Line Number** correctly jumps from 2 to 6, proving that newlines inside comments were counted correctly.

#### 3. Input containing invalid characters 

![image-20251226101723866](C:\Users\LENOVO\AppData\Roaming\Typora\typora-user-images\image-20251226101723866.png)

**Analysis of Results:**

- **No Silent Ignoring:** The lexer hit the `MISMATCH` pattern (`.`) instead of skipping the character or crashing with a generic Python error.
- **Predictable Behavior:** It raised a specific error message pointing exactly to **line 3**, making debugging easy for the user.





# Task 3: Reflection

**1. How did you use AI in this lab?** I used AI primarily for **code analysis and debugging**. Specifically:

- **Concept Explanation:** I asked the AI to explain why the original lexer was failing on inputs like `==` and why it crashed on comments.
- **Syntax Correction:** I used it to fix Python indentation errors and understand how to handle multi-line string inputs using triple quotes.
- **Refactoring:** The AI helped rewrite the `tokenize` function to move `re.compile` outside the loop for performance and implemented the logic to track line numbers.

**2. What challenges did you encounter when using AI for this task?**

- **Context Management:** At first, I had trouble figuring out how to insert my specific test cases into the function the AI provided. I had to explicitly ask how to format the input variable (`code_input`).
- **Over-explanation:** Sometimes the AI provided theoretical background (about Panic Mode or NFAs) when I simply wanted to know why the code crashed on a specific character.

**3. What AI suggestions worked well? What didn’t? Why?**

- **Worked Well:** The suggestion to **reorder the `TOKEN_SPEC`** was the most helpful. The AI explained that `OPERATOR` definitions for `==` must come before `=` and `FLOAT` before `INTEGER`. This immediately fixed the tokenization errors.
- **Didn't Work / Less Effective:** The initial suggestion for error handling was just to "raise an error." I had to refine this to include **line numbers** to make the error messages actually useful for debugging.

**4. Did working with AI change how you approached the lexer problem?** Yes. Initially, I was trying to fix the `while` loop logic manually. Working with AI shifted my focus to the **Declarative Specification (`TOKEN_SPEC`)**. I realized that a good lexer depends more on defining the correct Regular Expressions and their order, rather than writing complex procedural code inside the loop. It made me treat the lexer as a "rule engine" rather than a manual string parser.

**5. How confident are you now in explaining lexical analysis?** **Rating: 4/5** **Justification:** I am confident I can explain how a lexer breaks a stream of characters into tokens and why concepts like "Longest Match" (Maximal Munch) and "Rule Priority" are critical. I successfully built a working scanner that handles comments and errors. I reserve a 5/5 only because I still find writing complex Regular Expressions (like the one for strings `r'"(?:\\.|[^"\\])*"'`) challenging without assistance.