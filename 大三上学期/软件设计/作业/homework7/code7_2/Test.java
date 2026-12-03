package homework7_2;

public class Test {
    public static void main(String[] args) {
        Car bydCar = new BYD();
        Car gpsBydCar = new GPSDecorator(bydCar);
        Car fullBydCar = new DashCamDecorator(gpsBydCar);
        fullBydCar.showComponent();

        /*Car byd = new BYD();
        GPSDecorator gpsDecorator = new GPSDecorator();
        gpsDecorator.setCar(byd);
        DashCamDecorator dashCamDecorator = new DashCamDecorator();
        dashCamDecorator.setCar(gpsDecorator);
        dashCamDecorator.showComponent();*/
    }
}
