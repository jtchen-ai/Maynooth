# 题目
In daily office, many official documents need to be created, submitted and approved, such as feasibility analysis report, project proposal, software requirements specification, project progress report, etc. in order to improve work efficiency, templates are created for all kinds of official documents in OA system. Users can quickly create new official documents through these templates, These official document templates need to be managed uniformly. The system generates different new official documents according to different user requests. Please use the prototype pattern to OA system. FAR class and SRS class acts as concrete prototype classes, OfficialDocument class acts as an abstract prototype class, and clone () method is the prototype method, and display() method is used to display document information. PrototypeManager class is used to manager concrete prototype classes.
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230908143126.png)
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230908143137.png)

# 代码
```java
public abstract class OfficialDocument implements Cloneable{  
  
    protected String type;  
  
    @Override  
    public OfficialDocument clone() throws CloneNotSupportedException  
    {  
        return (OfficialDocument)super.clone();  
    }  
  
    public abstract void display();  
}
```

```java
class FAR extends OfficialDocument {  
    public FAR() {  
        type = "feasibility analysis report";  
    }  
  
    @Override  
    public FAR clone() throws CloneNotSupportedException {  
        return (FAR)super.clone();  
    }  
  
    @Override  
    public void display() {  
        System.out.println("《" + type + "》");  
    }  
}
```

```java
class SRS extends OfficialDocument {  
    public SRS() {  
        type = "software requirements specification";  
    }  
  
    @Override  
    public SRS clone() throws CloneNotSupportedException {  
        return (SRS)super.clone();  
    }  
  
    @Override  
    public void display() {  
        System.out.println("《" + type + "》");  
    }  
}
```

```java
import java.util.HashMap;  
import java.util.Map;  
  
class PrototypeManager {  
    private Map<String, OfficialDocument> prototypeMap = new HashMap<>();  
  
    public PrototypeManager() {  
        prototypeMap.put("far", new FAR());  
        prototypeMap.put("srs", new SRS());  
    }  
  
    public OfficialDocument getOfficialDocument(String type) throws CloneNotSupportedException {  
        OfficialDocument doc = prototypeMap.get(type);  
        if (doc != null) {  
            return doc.clone();  
        }  
        return null;  
    }  
  
    public static PrototypeManager getPrototypeManager() {  
        return new PrototypeManager();  
    }  
}
```

```java
public abstract class OfficialDocument implements Cloneable{  
  
    protected String type;  
  
    @Override  
    public OfficialDocument clone() throws CloneNotSupportedException  
    {  
        return (OfficialDocument)super.clone();  
    }  
  
    public abstract void display();  
}
```




# 输出结果
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230908143246.png)
