# 题目
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230908140846.png)

# 代码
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
public class Attachment {  
  
    private String name;  
  
}
```

```java
public class WeeklyLog extends Prototype {  
  
    private String name;  
    private String date;  
    private String content;  
    private Attachment attachment;  
  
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
  
    public Attachment getAttachment() {  
        return attachment;  
    }  
  
    public void setAttachment(Attachment attachment) {  
        this.attachment = attachment;  
    }  
}
```

```java
class Test {  
    public static void main(String args[]) throws CloneNotSupportedException {  
        WeeklyLog log_previous, log_new;  
        log_previous = new WeeklyLog(); //Create prototype object  
        Attachment attachment = new Attachment(); //Create attachment object  
        log_previous.setAttachment(attachment); //Add attachments to the weekly report  
        log_new = log_previous.clone(); //Call the clone method to create a clone object  
        //Compare weekly        System.out.println("Are the weekly reports the same? "+ (log_previous == log_new));  
        //Compare attachments  
        System.out.println("Are the attachments the same?" + (log_previous.getAttachment() == log_new.getAttachment()));  
    }  
}
```

# 结果
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230908141107.png)
