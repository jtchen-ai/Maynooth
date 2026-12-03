package Exercise2;

import java.io.ByteArrayInputStream;
import java.io.IOException;

public class ScannerTest {
    public static void main(String[] args) {
        // Define a test input string
        String input = "int a = /*5 + 3.14;*/ // This is a comment\n" +
                "float b = 3.14; // Another comment\n" +
                "x = 10.5; /* Block comment example */";

        // Create an InputStream from the string
        ByteArrayInputStream inputStream = new ByteArrayInputStream(input.getBytes());

        // Create an instance of MyScanner with the input stream
        MyScanner scanner = new MyScanner(inputStream);

        try {
            Token token;
            // Scan tokens until the end of the input
            while ((token = scanner.scan()) != null) {
                System.out.println("Token: " + token);
            }
        } catch (IOException | SyntaxException e) {
            System.err.println("Error: " + e.getMessage());
        }
    }
}
