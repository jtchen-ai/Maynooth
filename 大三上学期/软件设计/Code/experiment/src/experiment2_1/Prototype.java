package experiment2_1;



abstract class Prototype implements Cloneable{


    @Override
    public Prototype clone() throws CloneNotSupportedException{

        return (Prototype)super.clone();

    }

}
