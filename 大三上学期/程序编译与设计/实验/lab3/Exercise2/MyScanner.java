package Exercise2;

import java.io.IOException;
import java.io.InputStream;

public class MyScanner {
    private InputStream stream;
    private char peek = ' ';
    private int line = 1;
    private final java.util.Map<String, Word> words = new java.util.HashMap<>();

    public MyScanner(InputStream stream) {
        this.stream = stream;
    }

    public Token scan() throws IOException, SyntaxException {
        // Skip whitespaces and handle new lines
        for (;; peek = (char) stream.read()) {
            if (peek == ' ' || peek == '\t') {
                continue;
            } else if (peek == '\n') {
                line++;
            } else if (peek == (char) -1) {
                // End of stream, return null to indicate EOF
                return null;
            } else {
                break;
            }
        }

        // Handle single-line comments
        if (peek == '/') {
            peek = (char) stream.read();
            if (peek == '/') {
                // Single-line comment: ignore everything until the end of line
                while (peek != '\n' && peek != (char) -1) {
                    peek = (char) stream.read();
                }
                return scan(); // Recurse to continue scanning after comment
            } else if (peek == '*') {
                // Block comment: ignore everything between /* and */
                char prevPeek = ' ';
                while (peek != (char) -1) {
                    prevPeek = peek;
                    peek = (char) stream.read();
                    if (prevPeek == '*' && peek == '/') {
                        peek = ' '; // Skip past the closing comment
                        return scan(); // Recurse to continue scanning after comment
                    }
                }
                throw new SyntaxException("Unterminated block comment");
            } else {
                throw new SyntaxException("Unexpected character after '/'");
            }
        }

        // Handle relational operators
        if ("<=!>".indexOf(peek) > -1) {
            StringBuilder b = new StringBuilder();
            b.append(peek);
            peek = (char) stream.read();
            if (peek == '=') {
                b.append(peek);
            }
            return new Rel(b.toString());
        }

        // Handle floating point numbers
        if (Character.isDigit(peek) || peek == '.') {
            boolean isDotExist = false;
            StringBuilder b = new StringBuilder();
            do {
                if (peek == '.') {
                    isDotExist = true;
                }
                b.append(peek);
                peek = (char) stream.read();
            } while (isDotExist ? Character.isDigit(peek) : (Character.isDigit(peek) || peek == '.'));
            return new Num(Float.parseFloat(b.toString()));
        }

        // Handle words/identifiers
        if (Character.isLetter(peek)) {
            StringBuilder b = new StringBuilder();
            do {
                b.append(peek);
                peek = (char) stream.read();
            } while (Character.isLetterOrDigit(peek));
            String s = b.toString();
            Word w = words.get(s);
            if (w == null) {
                w = new Word(Tag.ID, s);
                words.put(s, w);
            }
            return w;
        }

        // Return single character token
        Token t = new Token(peek);
        peek = ' ';
        return t;
    }

}
