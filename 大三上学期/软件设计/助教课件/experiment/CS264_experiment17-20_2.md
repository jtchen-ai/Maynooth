# AbstractIterator
```java
package CS370.experiment17_20_2;  
  
public interface AbstractIterator {  
    void next(); // Move to the next element  
  
    boolean isLast(); // Check if current element is the last in the collection  
  
    void previous(); // Move to the previous element  
  
    boolean isFirst(); // Check if current element is the first in the collection  
  
    Object getNextItem(); // Get the next element  
  
    Object getPreviousItem(); // Get the previous element  
}
```

# AbstractObjectList
```java
package CS370.experiment17_20_2;  
  
import java.util.ArrayList;  
import java.util.List;  
  
public abstract class AbstractObjectList {  
    protected List<Object> objects = new ArrayList<>();  
  
    public AbstractObjectList(List<Object> objects) {  
        this.objects = objects;  
    }  
  
    public void addObject(Object obj) {  
        this.objects.add(obj);  
    }  
  
    public void removeObject(Object obj) {  
        this.objects.remove(obj);  
    }  
  
    public List<Object> getObjects() {  
        return this.objects;  
    }  
  
    public abstract AbstractIterator createIterator();  
}
```

# Client
```java
package CS370.experiment17_20_2;  
  
import java.util.ArrayList;  
import java.util.List;  
  
public class Client {  
    public static void main(String[] args) {  
        List<Object> products = new ArrayList<>();  
        products.add("Product 1");  
        products.add("Product 2");  
        products.add("Product 3");  
  
        ProductList productList = new ProductList(products);  
        AbstractIterator iterator = productList.createIterator();  
  
        System.out.println("Forward traversal:");  
        while (!iterator.isLast()) {  
            System.out.println(iterator.getNextItem());  
            iterator.next();  
        }  
  
        System.out.println("\nBackward traversal:");  
        while (!iterator.isFirst()) {  
            System.out.println(iterator.getPreviousItem());  
            iterator.previous();  
        }  
    }  
}
```

# ProductIterator
```java
package CS370.experiment17_20_2;  
  
import java.util.List;  
  
public class ProductIterator implements AbstractIterator {  
    private ProductList productList;  
    private List<Object> products;  
    private int cursor1;  
    private int cursor2;  
  
    public ProductIterator(ProductList list) {  
        this.productList = list;  
        this.products = list.getObjects();  
        this.cursor1 = 0;  
        this.cursor2 = products.size() - 1;  
    }  
  
    @Override  
    public void next() {  
        if (cursor1 < products.size()) {  
            cursor1++;  
        }  
    }  
  
    @Override  
    public boolean isLast() {  
        return cursor1 == products.size();  
    }  
  
    @Override  
    public void previous() {  
        if (cursor2 > -1) {  
            cursor2--;  
        }  
    }  
  
    @Override  
    public boolean isFirst() {  
        return cursor2 == -1;  
    }  
  
    @Override  
    public Object getNextItem() {  
        return products.get(cursor1);  
    }  
  
    @Override  
    public Object getPreviousItem() {  
        return products.get(cursor2);  
    }  
}
```

# ProductList
```java
package CS370.experiment17_20_2;  
  
import java.util.List;  
  
public class ProductList extends AbstractObjectList {  
    public ProductList(List<Object> products) {  
        super(products);  
    }  
  
    @Override  
    public AbstractIterator createIterator() {  
        return new ProductIterator(this);  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231228061633.png)
