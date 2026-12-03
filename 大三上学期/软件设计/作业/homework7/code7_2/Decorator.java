package homework7_2;

public abstract class Decorator implements Car{
    protected Car car;

    public Decorator(Car car) {
        this.car = car;
    }


//    public void setCar(Car c){
//        car = c;
//    }

    @Override
    public void showComponent() {
        if(car != null){
            car.showComponent();
        }
    }
}
