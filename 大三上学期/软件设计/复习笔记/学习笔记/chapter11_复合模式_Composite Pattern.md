# Chapter11  
## PPT概述  

### Gof定义与概念   
将对象组合成树结构以表示部分整体的层次结构。 Composite 让客户可以统一处理单个对象和对象的组合   
Compose objects into tree structures to represent part-whole hierarchies. Composite lets clients treat individual objects and compositions of objectsuniformly  

为了帮助您理解这个概念，我将从一个示例开始。考虑一家出售不同种类干果和坚果的商店；比如说腰果、枣子和核桃。这些项目中的每一个都与某个价格相关联。假设您可以购买任何这些单独的物品，或者您可以购买包含不同物品的“礼品包”（或盒装物品）。在这种情况下，数据包的成本是其组成部分的总和。复合模式在类似情况下很有用，在这种情况下，您可以以相同的方式处理单个部分和部分的组合，以便您可以统一地处理它们。    

此模式可用于表示对象的部分整体层次结构。在面向对象 x0002 的编程中，组合是由一个或多个相似对象组合而成的对象，其中每个对象都具有相似的功能。 （这也称为对象之间的“具有”关系）。这种模式的使用在树状数据结构中非常常见。如果可以正确应用它，则不需要区分分支和叶节点。您可以使用此模式实现两个关键目标。

### 类图介绍    
![image.png](https://s2.loli.net/2022/11/06/UPyzmXhoWnsa6O2.png)    

![image.png](https://s2.loli.net/2022/11/06/J8mgYrH492IRyQw.png)    

## 书籍示例和介绍   
书本的实现太逆天了，建议看后面的菜鸟教程版本    
### Java实现    
```java
import java.util.ArrayList;
import java.util.List;

interface IEmployee {
    void printStructures();

    int getEmployeeCount();
}

class CompositeEmployee implements IEmployee {
    //private static int employeeCount=0;
    private int employeeCount=0;
    private String name;
    private String dept;
    //The container for child objects
    private List<IEmployee> controls;
    //Constructor
    public CompositeEmployee(String name, String dept) {
        this.name = name;
        this.dept = dept;
        controls = new ArrayList<IEmployee>();
    }

    public void addEmployee(IEmployee e){
        controls.add(e);
    }

    public void removeEmployee(IEmployee e){
        controls.remove(e);
    }

    @Override
    public void printStructures() {
        System.out.println("\t" + this.name + " works in  " + this.dept);
        for (IEmployee e : controls) {
            e.printStructures();
        }
    }

    @Override
    public int getEmployeeCount() {
        employeeCount = controls.size();
        for (IEmployee e : controls) {
            employeeCount += e.getEmployeeCount();
        }
        return employeeCount;
    }
}

class Employee implements IEmployee {
    private String name;
    private String dept;
    private int employeeCount = 0;
    //Constructor
    public Employee(String name, String dept){
        this.name = name;
        this.dept = dept;
    }

    @Override
    public void printStructures() {
        System.out.println("\t\t"+this.name + " works in  " + this.dept);
    }

    @Override
    public int getEmployeeCount() {
        return employeeCount;//0    }
    }

    static class CompositePatternExample {
        /**
         * Principal is on top of college.
         * HOD -Maths and Comp. Sc directly reports to him
         * Teachers of Computer Sc. directly reports to HOD-CSE
         * Teachers of Mathematics directly reports to HOD-Maths
         */
        public static void main(String[] args) {
            System.out.println("***Composite Pattern Demo ***");
            //2 teachers other than HOD works in Mathematics department
            Employee mathTeacher1 = new Employee("Math Teacher-1","Maths");
            Employee mathTeacher2 = new Employee("Math Teacher-2","Maths");

            //teachers other than HOD works in Computer Sc. Department
            Employee cseTeacher1 = new Employee("CSE Teacher-1", "Computer Sc.");
            Employee cseTeacher2 = new Employee("CSE Teacher-2", "Computer Sc.");
            Employee cseTeacher3 = new Employee("CSE Teacher-3", "Computer Sc.");

            //The College has 2 Head of Departments-One from Mathematics, One
            // from Computer Sc.
            CompositeEmployee hodMaths = new CompositeEmployee("Mrs.S.Das(HOD- Maths)","Maths");
            CompositeEmployee hodCompSc = new CompositeEmployee("Mr. V.Sarcar(HOD-CSE)", "Computer Sc.");

            //Principal of the college
            CompositeEmployee principal = new CompositeEmployee("Dr.S.Som (Principal) "," Planning - Supervising - Managing ");

            //Teachers of Mathematics directly reports to HOD-Maths
            hodMaths.addEmployee(mathTeacher1);
            hodMaths.addEmployee(mathTeacher2);

            //Teachers of Computer Sc. directly reports to HOD-CSE
            hodCompSc.addEmployee(cseTeacher1);
            hodCompSc.addEmployee(cseTeacher2);
            hodCompSc.addEmployee(cseTeacher3);
            /*Principal is on top of college.HOD -Maths and Comp. Sc directly
            reports to him */

            principal.addEmployee(hodMaths);
            principal.addEmployee(hodCompSc);

            /*Printing the leaf-nodes and branches in the same way i.e.
            in each case, we are calling PrintStructures() method
            */
            System.out.println("\n Testing the structure of a Principal object");
            //Prints the complete structure

            principal.printStructures();
            System.out.println(" At present Principal has control over"+
                    principal.getEmployeeCount() + " number of employees.");
            System.out.println("\n Testing the structure of a HOD-CSE object: ");

            //Prints the details of Computer Sc, departmen
            hodCompSc.printStructures();
            System.out.println("At present HOD - CSE has control over "+ hodCompSc.getEmployeeCount() + " number of employees.");
            System.out.println("\n Testing the structure of a HOD-Maths object: ");

            //Prints the details of Mathematics department
            hodMaths.printStructures();
            System.out.println(" At present HOD - Maths has control over "+ hodMaths.getEmployeeCount() + " number of employees.");

            //Leaf node
            System.out.println("\n Testing the structure of a leaf node:");
            mathTeacher1.printStructures();
            System.out.println("At present Math Teacher-1 has control over "+ mathTeacher1.getEmployeeCount() + " number of employees.");
            /*Suppose, one computer teacher is leaving now from the organization*/
            hodCompSc.removeEmployee(cseTeacher2);
            System.out.println("\n After CSE Teacher-2 resigned, the organization has following members: ");
            principal.printStructures();
            System.out.println(" At present Principal has control over "+ principal.getEmployeeCount() + " number of employees");

            System.out.println("At present HOD-CSE has control over " +
                    hodCompSc.getEmployeeCount() + " number of employees");
            System.out.println("At present HOD-Maths has control over " +
                    hodMaths.getEmployeeCount() + " number of employees");
        }
    }
}

```

## 补充 
### 菜鸟教程补充    
主要解决：它在我们树型结构的问题中，模糊了简单元素和复杂元素的概念，客户程序可以像处理简单元素一样来处理复杂元素，从而使得客户程序与复杂元素的内部结构解耦  

何时使用： 1、您想表示对象的部分-整体层次结构（树形结构）。 2、您希望用户忽略组合对象与单个对象的不同，用户将统一地使用组合结构中的所有对象。   

优点： 1、高层模块调用简单。 2、节点自由增加    

缺点：在使用组合模式时，其叶子和树枝的声明都是实现类，而不是接口，违反了依赖倒置原则    

### 菜鸟教程实现    
![image.png](https://s2.loli.net/2022/11/06/kiQhEl7rTDJzwV4.png)    

```java
// 创建对应的Employee类 
import java.util.ArrayList;
import java.util.List;
 
public class Employee {
    //基本信息
    private String name;
    private String dept;
    private int salary;  

   // 记录的下属。实际上就是利用这个结构把节点连起来  
    private List<Employee> subordinates;
 
   //构造函数
    public Employee(String name,String dept, int sal) {
        this.name = name;
        this.dept = dept;
        this.salary = sal;
        subordinates = new ArrayList<Employee>();
    }

    // 管理下属（增加和删除）================   
    public void add(Employee e) {
        subordinates.add(e);
    }

    public void remove(Employee e) {
        subordinates.remove(e);
    }
    //======================================

    //得到对应的下属列表    
    public List<Employee> getSubordinates(){
        return subordinates;
    }

    public String toString(){
        return ("Employee :[ Name : "+ name 
        +", dept : "+ dept + ", salary :"
        + salary+" ]");
    }   
}

// 测试执行示例：   
public class CompositePatternDemo {
   public static void main(String[] args) {
      Employee CEO = new Employee("John","CEO", 30000);
 
      Employee headSales = new Employee("Robert","Head Sales", 20000);
 
      Employee headMarketing = new Employee("Michel","Head Marketing", 20000);
 
      Employee clerk1 = new Employee("Laura","Marketing", 10000);
      Employee clerk2 = new Employee("Bob","Marketing", 10000);
 
      Employee salesExecutive1 = new Employee("Richard","Sales", 10000);
      Employee salesExecutive2 = new Employee("Rob","Sales", 10000);
 
      CEO.add(headSales);
      CEO.add(headMarketing);
 
      headSales.add(salesExecutive1);
      headSales.add(salesExecutive2);
 
      headMarketing.add(clerk1);
      headMarketing.add(clerk2);
 
      //打印该组织的所有员工
      System.out.println(CEO); 

      // 这里利用foreach+树状结构，打印员工及其下属 
      for (Employee headEmployee : CEO.getSubordinates()) {
         System.out.println(headEmployee);
         for (Employee employee : headEmployee.getSubordinates()) {
            System.out.println(employee);
         }
      }        
   }
}

``` 

### 1. 使用复合设计模式有什么好处？ 
• 在树状结构中，您可以统一处理复合对象（分支）和单个对象（叶节点）。        
• 使用这种设计模式实现部分整体层次结构是很常见的。  
• 您可以轻松地将新组件添加到现有架构或从架构中删除现有组件。    

• In a tree-like structure, you can treat both the composite objects  (branches) and the individual objects (leaf-nodes) uniformly.  
• It is very common to implement a part-whole hierarchy using this  design pattern.     
• You can easily add a new component to an existing architecture  or delete an existing component from your architecture.   

### 2.使用复合设计模式有哪些缺点？    
• 如果您想维护子节点的顺序（例如，如果解析树表示为组件），您可能需要付出额外的努力。    
• 如果您正在处理不可变对象，则不能简单地删除它们。  
• 您可以轻松添加新组件，但这种支持可能会导致未来的维护开销。有时，您想要处理具有特殊组件的复合对象。这种约束可能会导致额外的开发成本，因为您可能需要实现动态检查机制来支持该概念    

• If you want to maintain the ordering of child nodes (e.g., if parse  trees are represented as components), you may need to use  additional efforts.   
• If you are dealing with immutable objects, you cannot simply  delete those.   
• You can easily add a new component but that kind of support can  cause maintenance overhead in the future. Sometimes, you want  to deal with a composite object that has special components.  This kind of constraint can cause additional development  costs because you may need to implement a dynamic checking  mechanism to support the concept  