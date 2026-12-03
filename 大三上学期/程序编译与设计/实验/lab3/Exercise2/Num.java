package Exercise2;

public class Num extends Token {
    private final Float value;

    public Num(Float value) {
        super(' ');  // Use a space or any other placeholder for the token value
        this.value = value;
    }

    @Override
    public String toString() {
        return value.toString();
    }
}

