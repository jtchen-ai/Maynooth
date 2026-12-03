package homework7_3;

public class Circlefill extends Decorator{
    public Circlefill(Shape shape) {
        super(shape);
    }
    public void setEdgeFill(){
        System.out.println("Setting edge filled...");
    }

    @Override
    public void draw() {
        super.draw();
        setEdgeFill();
    }
}
