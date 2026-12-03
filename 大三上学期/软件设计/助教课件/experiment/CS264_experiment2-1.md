![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230908134804.png)

# code
```java
public abstract class Prototype implements Cloneable  
{  
    @Override  
    public Prototype clone() throws CloneNotSupportedException  
    {  
        return (Prototype)super.clone();  
    }  
}
```

```java
public class WeeklyLog extends Prototype{  
  
    private String name;  
    private String date;  
    private String content;  
  
    @Override  
    public WeeklyLog clone() throws CloneNotSupportedException  
    {  
        return (WeeklyLog)super.clone();  
    }  
  
    public String getName() {  
        return name;  
    }  
  
    public void setName(String name) {  
        this.name = name;  
    }  
  
    public String getDate() {  
        return date;  
    }  
  
    public void setDate(String date) {  
        this.date = date;  
    }  
  
    public String getContent() {  
        return content;  
    }  
  
    public void setContent(String content) {  
        this.content = content;  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230908134856.png)
