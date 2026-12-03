# Person
```java
public interface Person {  
  
    void BuyProduct(String name);  
  
}
```

# ProxyBuyPerson
```java
  
import java.util.HashMap;  
import java.util.List;  
import java.util.Map;  
  
public class ProxyBuyPerson implements Person {  
  
    private RealBuyPerson realBuyPerson;  
    private List<String> preBuyProduct;  
    private Map<String, Double> postBuyProduct;  
  
    public ProxyBuyPerson(RealBuyPerson realBuyPerson) {  
        this.realBuyPerson = realBuyPerson;  
        preBuyProduct = realBuyPerson.PreBuyProduct();  
        postBuyProduct = new HashMap<>();  
        for (String product : preBuyProduct) {  
            BuyProduct(product);  
        }  
    }  
  
    @Override  
    public void BuyProduct(String name) {  
        System.out.println("Proxy Man is buying " + name + " on broad...");  
        postBuyProduct.put(name, 100.0); // 假设每件物品都是100，实际应该根据物品名从数据库获取价格（？  
    }  
  
    public void PostBuyProduct() {  
        double total = 0;  
        for (String productName : postBuyProduct.keySet()) {  
            total += postBuyProduct.get(productName);  
        }  
        System.out.println("Total Price: " + total);  
    }  
}
```

# RealBuyPerson
```java
public class RealBuyPerson implements Person {  
  
    private List<String> preBuyProduct = new ArrayList<>();  
  
    @Override  
    public void BuyProduct(String name) {  
        preBuyProduct.add(name);  
    }  
  
    public List<String> PreBuyProduct() {  
        return preBuyProduct;  
    }  
}
```

# Test
```java
public class Test {  
  
    public static void main(String[] args) {  
        RealBuyPerson friend1 = new RealBuyPerson();  
        friend1.BuyProduct("product A");  
        friend1.BuyProduct("product B");  
  
        ProxyBuyPerson proxyBuyPerson1 = new ProxyBuyPerson(friend1);  
        proxyBuyPerson1.PostBuyProduct();  
  
        System.out.println("----------");  
  
        RealBuyPerson friend2 = new RealBuyPerson();  
        friend2.BuyProduct("product C");  
        ProxyBuyPerson proxyBuyPerson2 = new ProxyBuyPerson(friend2);  
        proxyBuyPerson2.PostBuyProduct();  
  
    }  
  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231022000041.png)
