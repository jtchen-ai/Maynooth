package homework7_2;

public class DashCamDecorator extends Decorator{
    public DashCamDecorator(Car gpsBydCar) {
        super(gpsBydCar);
    }

    @Override
    public void showComponent() {
        super.showComponent();
        System.out.println("Dash Cam Decorator is in action.");
        addGrapher();
    }
    public void addGrapher(){
        System.out.println("Grapher is added.");
    }
}
