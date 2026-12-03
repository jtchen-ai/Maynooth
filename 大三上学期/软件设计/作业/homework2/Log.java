package homework2_2;

public abstract class Log implements Cloneable{
    public Log clone() throws CloneNotSupportedException{
        return (Log)super.clone();
    }
}
