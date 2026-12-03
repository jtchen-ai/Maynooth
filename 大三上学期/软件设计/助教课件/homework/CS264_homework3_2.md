# Builder
```java
//The common interface  
interface Builder  
{  
    void startUpOperations();  
    void addCPU();  
    void addRAM();  
    void addDisplay();  
    void addKeyboard();  
    /*The following method is used to retrieve the object that is constructed.*/  
    Product getComputer();  
}
```

# Product
```java
import java.util.LinkedList;  
  
// Product class  
class Product  
{  
    /* You can use any data structure that you prefer.  
    I have used LinkedList<String> in this case.*/    private LinkedList<String> parts;  
    public Product()  
    {  
        parts = new LinkedList<String>();  
    }  
    public void add(String part)  
    {  
         //Adding parts  
         parts.addLast(part);  
    }  
    public void showProduct()  
    {  
         System.out.println("\nProduct completed as below :");  
         for (String part: parts)  
          System.out.println(part);  
    }  
}
```

# Director
```java
// Director class  
class Director  
{  
    Builder builder;  
    // Director knows how to use the builder and the sequence of steps.  
    public void construct(Builder builder)  
    {  
        this.builder = builder;  
        builder.startUpOperations();  
        builder.addCPU();  
        builder.addRAM();  
        builder.addDisplay();  
        builder.addKeyboard();  
    }  
}
```

# Mac
```java
  
//Mac class  
class Mac implements Builder  
{  
    private String brandName;  
    private Product product;  
    public Mac(String brand)  
    {  
        product = new Product();  
        this.brandName = brand;  
    }  
    @Override  
    public void startUpOperations()  
    {  
        //Starting with brand name  
        product.add(String.format("Mac model is :%s",this.brandName));  
    }  
    @Override  
    public void addCPU()  
    {  
     product.add("This is a CPU of a Mac");  
    }  
    @Override  
    public void addRAM()  
    {  
     product.add("Add RAM");  
    }  
    @Override  
    public void addDisplay()  
    {  
     product.add("Add Display");  
    }  
    @Override  
    public void addKeyboard()  
    {  
        product.add("Add Keyboard");  
    }  
    @Override  
    public Product getComputer()  
    {  
     return product;  
    }  
}
```

# Lenovo
```java
//Motorcycle class  
class Lenovo implements Builder  
{  
    private String brandName;  
    private Product product;  
    public Lenovo(String brand)  
    {  
    product = new Product();  
    this.brandName = brand;  
    }  
    public void startUpOperations()  
    {  
        //Starting with brand name  
        product.add(String.format("Lenovo model is :%s",this.brandName));  
    }  
    @Override  
    public void addCPU()  
    {  
        product.add("This is a CPU of a Lenovo");  
    }  
    @Override  
    public void addRAM()  
    {  
        product.add("Add RAM");  
    }  
    @Override  
    public void addDisplay()  
    {  
        product.add("Add Display");  
    }  
    @Override  
    public void addKeyboard()  
    {  
        product.add("Add Keyboard");  
    }  
    @Override  
    public Product getComputer()  
    {  
        return product;  
    }  
}
```

# BuilderPatternExample
```java
public class BuilderPatternExample {  
    public static void main(String[] args) {  
       System.out.println("***Builder Pattern Demo***");  
       Director director = new Director();  
       Builder macComputer = new Mac("mac123");  
       Builder lenovoComputer = new Lenovo("lenovo123");  
        // Making Mac  
        director.construct(macComputer);  
        Product p1 = macComputer.getComputer();  
        p1.showProduct();  
        //Making Lenovo  
        director.construct(lenovoComputer );  
        Product p2 = lenovoComputer.getComputer();  
        p2.showProduct();  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230927223009.png)
