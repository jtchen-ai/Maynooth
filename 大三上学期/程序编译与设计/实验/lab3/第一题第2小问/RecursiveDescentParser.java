package Exercise1;

public class RecursiveDescentParser {
    private String input;  // 输入的字符串
    private int pos;       // 当前解析位置
    private String lookahead; // 当前的预测符号（下一个要解析的字符）

    public RecursiveDescentParser(String input) {
        this.input = input;
        this.pos = 0;  // 从字符串的起始位置开始
        this.lookahead = getNextTerminal();  // 初始化 lookahead 为第一个字符
    }

    // 获取当前的字符（预测符号）
    private String getNextTerminal() {
        if (pos < input.length()) {
            return String.valueOf(input.charAt(pos));
        } else {
            return null;  // 如果输入结束，返回 null
        }
    }

    // 消费当前的预测符号（与终结符匹配）
    private void match(String expected) {
        if (lookahead != null && lookahead.equals(expected)) {
            pos++;  // 消耗当前字符
            lookahead = getNextTerminal();  // 更新 lookahead 为下一个字符
        } else {
            throw new SyntaxException("Syntax error: unexpected token " + lookahead);
        }
    }

    // 解析 S -> S ( S ) S | ε
    private void S() {
        if (lookahead != null && lookahead.equals("(")) {
            match("(");
            S();
            match(")");
            S();
        }

    }

    // 解析函数，从 S 开始解析
    public void parse() {
        S();  // 从 S 开始解析
        if (lookahead != null) {
            throw new SyntaxException("Syntax error: unexpected token " + lookahead);
        }
        System.out.println("Parsing successful!");
    }

    public static void main(String[] args) {
        // 测试用例 1：有效输入
        String input1 = "(())";
        RecursiveDescentParser parser1 = new RecursiveDescentParser(input1);
        try {
            parser1.parse();
        } catch (SyntaxException e) {
            System.out.println(e.getMessage());
        }

        // 测试用例 2：无效输入（括号不匹配）
        String input2 = "(()";
        RecursiveDescentParser parser2 = new RecursiveDescentParser(input2);
        try {
            parser2.parse();
        } catch (SyntaxException e) {
            System.out.println(e.getMessage());
        }
    }
}

// 定义自定义异常类，用于语法错误
class SyntaxException extends RuntimeException {
    public SyntaxException(String message) {
        super(message);
    }
}
