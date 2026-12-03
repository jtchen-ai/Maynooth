package Exercise2;

public class Word extends Token {
    public static final int ID = 256;  // Arbitrary constant for identifiers or keywords
    private final String name;

    public Word(int tag, String name) {
        super(' ');  // Use a space or any other placeholder for the token value
        this.name = name;
    }

    @Override
    public String toString() {
        return name;
    }
}

