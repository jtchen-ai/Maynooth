# FileWriterCaretaker
```java
package CS370.experiment17_20_3;  
  
public class FileWriterCaretaker {  
    private Memento memento;  
  
    public void save(FileWriterUtil fileWriter) {  
        this.memento = fileWriter.save();  
    }  
  
    public void undo(FileWriterUtil fileWriter) {  
        fileWriter.restore(memento);  
    }  
}
```

# FileWriterUtil
```java
package CS370.experiment17_20_3;  
  
public class FileWriterUtil {  
    private String filename;  
    private StringBuilder content;  
  
    public FileWriterUtil(String file) {  
        this.filename = file;  
        this.content = new StringBuilder();  
    }  
  
    @Override  
    public String toString() {  
        return this.content.toString();  
    }  
  
    public void write(String str) {  
        content.append(str);  
    }  
  
    public Memento save() {  
        return new FileWriterUtilMemento(this.filename, this.content.toString());  
    }  
  
    // Restores to the state as per the memento object  
    public void restore(Memento memento) {  
        FileWriterUtilMemento m = (FileWriterUtilMemento) memento;  
        this.filename = m.filename;  
        this.content = new StringBuilder(m.content);  
    }  
  
    // The Memento class is a private static inner class  
    private static class FileWriterUtilMemento implements Memento {  
        private String filename;  
        private String content;  
  
        public FileWriterUtilMemento(String filename, String content) {  
            this.filename = filename;  
            this.content = content;  
        }  
    }  
}
```

# Memento
```java
package CS370.experiment17_20_3;  
  
public interface Memento {  
    // This interface acts as a marker interface to provide type safety  
}
```

# Test
```java
package CS370.experiment17_20_3;  
  
public class Test {  
    public static void main(String[] args) {  
        FileWriterCaretaker caretaker = new FileWriterCaretaker();  
  
        FileWriterUtil fileWriter = new FileWriterUtil("data.txt");  
        fileWriter.write("First Set of Data\n");  
        System.out.println("The content of data.txt:\n" + fileWriter);  
  
        // saving the file  
        caretaker.save(fileWriter);  
        // writing more data  
        fileWriter.write("Second Set of Data\n");  
  
        // checking file contents  
        System.out.println("The content of data.txt:\n" + fileWriter);  
  
        // undo the last save  
        caretaker.undo(fileWriter);  
  
        // checking file content again  
        System.out.println("After undo:\n" + fileWriter);  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231228061926.png)
