package Exercise2;

public class Token {
    public final char value;

    public Token(char value) {
        this.value = value;
    }

    @Override
    public String toString() {
        return String.valueOf(value);
    }
}

