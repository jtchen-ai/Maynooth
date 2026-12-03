# Prototype
```java
package CS264.experiment2.question2;  
  
public abstract class Log implements Cloneable  
{  
    @Override  
    public Log clone() throws CloneNotSupportedException  
    {  
        return (Log)super.clone();  
    }  
}
```

# WeeklyLog
```java
package CS264.experiment2.question2;  
  
public class WeeklyLog extends Log {  
  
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