# Chapter18  
## PPT概述  

### Gof定义与概念   
提供一种在不暴露其底层表示的情况下顺序访问聚合对象元素的方法。  
Provide a way to access the elements of an aggregate object sequentially without exposing its underlying representation.    

使用迭代器，客户端对象可以遍历容器（或对象集合）以访问其元素，而无需知道这些数据在内部是如何存储的。当您需要以标准和统一的方式遍历不同种类的集合对象时，这个概念非常有用。以下是有关此模式的一些要点。  
Using iterators, a client object can traverse a container (or a collection of objects) to access its elements without knowing how these data are stored internally. The concept is very useful when you need to traverse different kinds of collection objects in a standard and uniform way. The following are some important points about this pattern.   

• 常用于遍历树状结构的节点。因此，在许多情况下，您可能会注意到迭代器模式与复合模式的结合使用。  
• 迭代器的作用不限于遍历。此角色可以变化以支持各种要求。    
• 客户端看不到实际的遍历机制。客户端程序仅使用本质上是公共的迭代器方法。    

• It is often used to traverse the nodes of a tree-like structure. So, in many scenarios, you may notice the use of iterator patterns with composite patterns.  
• The role of an iterator is not limited to traversing. This role can vary to support various requirements.     
• Clients cannot see the actual traversal mechanism. A client program only uses the iterator methods that are public in nature.     

![503_8LURKO_TCN_`2__G05W.png](https://s2.loli.net/2022/12/06/sj2a6dvFYQJILSP.png)  

参与者如下： 
• Iterator：访问或遍历元素的接口。  
• ConcreteIterator：实现迭代器接口方法。它还可以跟踪聚合遍历中的当前位置。  
• Aggregate：定义一个可以创建迭代器对象的接口。     
• ConcreteAggregate：实现聚合接口。它返回一个 ConcreteIterator 的实例。 

### 实例    
同样，假设大学艺术系使用数组数据结构来维护学生的记录。科学系使用链表数据结构来保存学生的记录。行政部门不关心不同的数据结构，他们只是对从每个部门获取数据感兴趣，他们希望以通用的方式访问数据。  

### 类图介绍    
![image.png](https://s2.loli.net/2022/12/06/Zt2zJSMepX96hx4.png)    

![image.png](https://s2.loli.net/2022/12/06/famwtUh8DOXYL9M.png)    

## 书籍示例和介绍   
### Java实现
```java
interface Subjects
{
    Iterator createIterator();
    // Subjects 接口 设计了createIterator()方法以让它得到对应的 迭代器  
}
class Arts implements Subjects
{
    private String[] papers;
    public Arts()
    {
        papers = new String[] { "English","History",
                "Geography","Psychology" };
    }
    public Iterator createIterator()
    {
        return new ArtsIterator(papers); // Arts的createIterator返回对应的ArtsIterator()    
    }
}
interface Iterator
{
    void first();//Reset to first element 重置为第一个元素  
    String next();//To get the next element 得到下一关元素  
    String currentItem();//To retrieve the current element 取回目前的元素    
    boolean hasNext();//To check whether there is any next element or not. // 判断是否有下一关元素  
}

// 专门对应 Arts 类 所做的迭代器    
class ArtsIterator implements Iterator
{
    private String[] papers;
    private int position;
    public ArtsIterator(String[] papers)
    {
        // 传入对应的String[] 并设置初始的position为0   
        this.papers = papers;
        position = 0;
    }
    @Override
    public void first()
    {
        position = 0; // First即把position
    }
    @Override
    public String next()
    {
//System.out.println("Currently pointing to: "+ this.currentItem());
        return papers[position++];
        // 返回值，然后++   
    }
    @Override
    public String currentItem()
    {
        return papers[position];
        // 得到当前值，然后不变 
    }
    @Override
    public boolean hasNext()
    {
        // 通过对比length判断是否越界   
        if(position >= papers.length)
            return false;
        return true;
    }
}
class IteratorPatternExample {
    public static void main(String[] args) {
        System.out.println("***Iterator Pattern Demo***");
        Subjects artsSubjects = new Arts();
        Iterator iteratorForArts = artsSubjects.createIterator();
        System.out.println("\n Arts subjects are as follows:");
        while (iteratorForArts.hasNext())
        {
            System.out.println(iteratorForArts.next());
        }
//Moving back to first element
        iteratorForArts.first();
        System.out.println(" Currently pointing back to: "+
                iteratorForArts.currentItem());
    }
}
```

## 补充 
### 1.迭代器模式有什么用？  
• 您可以在不知道其内部细节的情况下遍历对象结构。因此，如果您有一个包含不同子集合的集合（例如，您的容器与数组、列表或链表等混合在一起），您仍然可以遍历整个集合并以通用方式处理元素，而无需了解内部细节或它们之间的差异。    
• You can traverse an object structure without knowing its internal details. As a result, if you have a collection of different subcollections (e.g., your container is mixed up with arrays, lists, or linked lists, etc.), you can still traverse the overall collection and deal with the elements in a universal way without knowing the internal details or differences among them.    

• 你可以用不同的方式遍历一个集合。你也可以提供一个同时支持多个遍历的实现。  
• You can traverse a collection in different ways. You can also provide an implementation that supports multiple traversals simultaneously. 

### 2.与此模式相关的主要挑战是什么？    
理想情况下，在遍历/迭代过程中，您不应对核心架构进行任何意外修改。   

### 菜鸟教程补充    
优点： 
1、它支持以不同的方式遍历一个聚合对象。     
2、迭代器简化了聚合类。     
3、在同一个聚合上可以有多个遍历。   
4、在迭代器模式中，增加新的聚合类和迭代器类都很方便，无须修改原有代码。 

缺点：
由于迭代器模式将存储数据和遍历数据的职责分离，增加新的聚合类需要对应增加新的迭代器类，类的个数成对增加，这在一定程度上增加了系统的复杂性。  

意图：提供一种方法顺序访问一个聚合对象中各个元素, 而又无须暴露该对象的内部表示。

主要解决：不同的方式来遍历整个整合对象。

何时使用：遍历一个聚合对象。    