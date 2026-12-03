package homework7_3;


public class Edgefill extends Decorator {
    public Edgefill(Shape shape) {
        super(shape);
    }

    public void setEdgeColor(){
        System.out.println("Setting edge color...");
    }
    @Override
    public void draw() {
        super.draw();
        setEdgeColor();
    }
}
