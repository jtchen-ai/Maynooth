package homework1_3;

class Saler {
    private int sales;
    private static final Saler saler = new Saler();

    private Saler(){
        sales = 0;
    }

    public void addSales(int amount){
        sales += amount;
    }
    public int getSales(){
        return sales;
    }
    public static Saler getSaler(){
        System.out.println("You now have a saler.");
        return saler;
    }

}
