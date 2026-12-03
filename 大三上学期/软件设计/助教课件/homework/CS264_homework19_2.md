
# Article
```java
package CS370.homework19_2;  
  
// Originator: Article  
class Article {  
    private int id;  
    private String title;  
    private String content;  
  
    public Article(int id, String title, String content) {  
        this.id = id;  
        this.title = title;  
        this.content = content;  
    }  
  
    // Create a memento  
    public ArticleMemento createMemento() {  
        return new ArticleMemento(id, title, content);  
    }  
  
    // Restore state from a memento  
    public void restore(ArticleMemento memento) {  
        this.id = memento.getId();  
        this.title = memento.getTitle();  
        this.content = memento.getContent();  
    }  
  
    // Getters and setters for the article attributes  
    public int getId() {  
        return id;  
    }  
  
    public String getTitle() {  
        return title;  
    }  
  
    public String getContent() {  
        return content;  
    }  
  
    public void setId(int id) {  
        this.id = id;  
    }  
  
    public void setTitle(String title) {  
        this.title = title;  
    }  
  
    public void setContent(String content) {  
        this.content = content;  
    }  
  
    // Additional methods for demonstration  
    public void display() {  
        System.out.println("Article - ID: " + id + ", Title: " + title + ", Content: " + content);  
    }  
}
```

# ArticleMemento
```java
package CS370.homework19_2;  
  
// Memento: ArticleMemento  
class ArticleMemento {  
    private int id;  
    private String title;  
    private String content;  
  
    public ArticleMemento(int id, String title, String content) {  
        this.id = id;  
        this.title = title;  
        this.content = content;  
    }  
  
    // Getters for restoring state  
    public int getId() {  
        return id;  
    }  
  
    public String getTitle() {  
        return title;  
    }  
  
    public String getContent() {  
        return content;  
    }  
}
```

# Test
```java
package CS370.homework19_2;  
  
// Caretaker: Test  
public class Test {  
    public static void main(String[] args) {  
        // Create an article  
        Article article = new Article(1, "Design Patterns", "Introduction to Memento Pattern");  
  
        // Display the original article  
        System.out.println("Original Article:");  
        article.display();  
  
        // Create a memento and change the article  
        ArticleMemento memento = article.createMemento();  
        article.setTitle("Updated Design Patterns");  
        article.setContent("Memento Pattern implementation");  
  
        // Display the modified article  
        System.out.println("\nModified Article:");  
        article.display();  
  
        // Restore the article from the memento  
        article.restore(memento);  
  
        // Display the restored article  
        System.out.println("\nRestored Article:");  
        article.display();  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231206115311.png)
