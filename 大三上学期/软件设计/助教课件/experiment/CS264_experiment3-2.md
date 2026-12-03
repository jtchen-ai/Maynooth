# Human
```java
public class Human {  
  
    private final String head;  
    private final String body;  
    private final String hands;  
    private final String feet;  
  
    protected Human(HumanBuilder builder) {  
        this.head = builder.head;  
        this.body = builder.body;  
        this.hands = builder.hands;  
        this.feet = builder.feet;  
    }  
  
    protected String showHuman() {  
        return "Human{" +  
                "head='" + head + '\'' +  
                ", body='" + body + '\'' +  
                ", hands='" + hands + '\'' +  
                ", feet='" + feet + '\'' +  
                '}';  
    }  
  
}
```

# HumanBuilder
```java
public class HumanBuilder {  
  
    protected String head;  
    protected String body;  
    protected String hands;  
    protected String feet;  
  
    public HumanBuilder head(String head) {  
        this.head = head;  
        return this;    }  
  
    protected HumanBuilder body(String body) {  
        this.body = body;  
        return this;    }  
  
    protected HumanBuilder hands(String hands) {  
        this.hands = hands;  
        return this;    }  
  
    protected HumanBuilder feet(String feet) {  
        this.feet = feet;  
        return this;    }  
  
    protected Human build() {  
        return new Human(this);  
    }  
}
```

# Test
```java
public class Test {  
  
    public static void main(String[] args) {  
        HumanBuilder builder = new HumanBuilder();  
  
        Human human = builder  
                .head("this is a head")  
                .body("this is a body")  
                .hands("these are hands")  
                .feet("these are feet")  
                .build();  
  
        System.out.println(human.showHuman());  
    }  
  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231007012832.png)
