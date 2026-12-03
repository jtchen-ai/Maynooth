package homework3_2;

public class Test {
    public static void main(String[] args) {
        System.out.println("***Builder Pattern Demo***");
        Director director = new Director();
        Builder MacComputer = new Mac("Mac");
        Builder LenovoComputer = new Lenovo("Lenovo");
        director.construct(MacComputer);
        Product p1 = MacComputer.getProduct();
        p1.showProduct();
        director.construct(LenovoComputer);
        Product p2 = LenovoComputer.getProduct();
        p2.showProduct();
    }
}
