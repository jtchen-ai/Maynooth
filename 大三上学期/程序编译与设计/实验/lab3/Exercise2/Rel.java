package Exercise2;

public class Rel extends Token {
    private final String relOperator;

    public Rel(String relOperator) {
        super(' ');  // Use a space or any other placeholder for the token value
        this.relOperator = relOperator;
    }

    @Override
    public String toString() {
        return relOperator;
    }
}

