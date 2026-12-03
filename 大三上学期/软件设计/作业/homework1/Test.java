package homework1_3;

public class Test {
    public static void main(String[] args) {
        Saler saler1 = Saler.getSaler();
        Saler saler2 = Saler.getSaler();

        saler1.addSales(2);
        saler2.addSales(20);

        System.out.println("The sales of saler1 is: "+saler1.getSales());
        System.out.println("The sales of saler2 is: "+saler2.getSales());
    }
}
