package homework7_3;

public class Test {
    public static void main(String[] args) {
        Shape circle = new Circle();
        System.out.println("Circle without decoration:");
        circle.draw();
        System.out.println("---------------------------------");

        Shape shadedCircle = new Edgefill(circle);
        System.out.println("Circle with edge shadows:");
        shadedCircle.draw();
        System.out.println("---------------------------------");

        Shape filledCircle = new Circlefill(circle);
        System.out.println("Circle with fill colors:");
        filledCircle.draw();
        System.out.println("---------------------------------");

        Shape shadedAndFilledCircle = new Edgefill(filledCircle);
        System.out.println("Circle with edge shadows and fill colors:");
        shadedAndFilledCircle.draw();

    }
}
