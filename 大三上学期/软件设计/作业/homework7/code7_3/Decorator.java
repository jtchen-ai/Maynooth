package homework7_3;

public abstract class Decorator implements Shape{
    protected Shape shape;
    public Decorator(Shape shape){
        this.shape = shape;
    }
    @Override
    public void draw() {
        if(shape != null){
            shape.draw();
        }
    }
}
