package homework7_2;

public class GPSDecorator extends Decorator{
    public GPSDecorator(Car bydCar) {
        super(bydCar);
    }

    @Override
    public void showComponent() {
        super.showComponent();
        System.out.println("GPS Decorator is in action.");
        addGPS();
    }
    public void addGPS(){
        System.out.println("GPS is added.");
    }
}
