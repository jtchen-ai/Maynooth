# Describe
We can use Composite Pattern in this problem

# Code
## Client
```java
public class Client {  
    public static void main(String[] args) {  
        OrganizationComponent university = new University("--Fuzhou University--", "211");  
        OrganizationComponent college = new College("-School of computer and bigdata-", "Computer related major");  
        OrganizationComponent college2 = new College("-College of Arts-", "Literature and history major");  
  
        college.add(new Department("computer technology", "Specialized master"));  
        college.add(new Department("Computer science and technology", "Academic master"));  
  
        college2.add(new Department("Chinese literature", "traditional culture"));  
        college2.add(new Department("Foreign literature", "Foreign culture"));  
  
        university.add(college);  
        university.add(college2);  
  
        university.print();  
    }  
}
```

## College
```java
class College implements OrganizationComponent {  
    private String name;  
    private String description;  
    private List<OrganizationComponent> departments;  
  
    public College(String name, String description) {  
        this.name = name;  
        this.description = description;  
        this.departments = new ArrayList<>();  
    }  
  
    @Override  
    public void add(OrganizationComponent component) {  
        departments.add(component);  
    }  
  
    @Override  
    public void remove(OrganizationComponent component) {  
        departments.remove(component);  
    }  
  
    @Override  
    public void print() {  
        System.out.println(name + ": " + description);  
        for (OrganizationComponent department : departments) {  
            department.print();  
        }  
    }  
}
```

## Department
```java
class Department implements OrganizationComponent {  
    private String name;  
    private String description;  
  
    public Department(String name, String description) {  
        this.name = name;  
        this.description = description;  
    }  
  
    @Override  
    public void add(OrganizationComponent component) {  
        // Leaf nodes do not support adding components  
        throw new UnsupportedOperationException("Cannot add to a department");  
    }  
  
    @Override  
    public void remove(OrganizationComponent component) {  
        // Leaf nodes do not support removing components  
        throw new UnsupportedOperationException("Cannot remove from a department");  
    }  
  
    @Override  
    public void print() {  
        System.out.println("  " + name + ": " + description);  
    }  
}
```

## OrganizationComponent
```java
interface OrganizationComponent {  
    void add(OrganizationComponent component);  
  
    void remove(OrganizationComponent component);  
  
    void print();  
}
```

## University
```java
class University implements OrganizationComponent {  
    private String name;  
    private String ranking;  
    private List<OrganizationComponent> colleges;  
  
    public University(String name, String ranking) {  
        this.name = name;  
        this.ranking = ranking;  
        this.colleges = new ArrayList<>();  
    }  
  
    @Override  
    public void add(OrganizationComponent component) {  
        colleges.add(component);  
    }  
  
    @Override  
    public void remove(OrganizationComponent component) {  
        colleges.remove(component);  
    }  
  
    @Override  
    public void print() {  
        System.out.println(name + " - Ranking: " + ranking);  
        for (OrganizationComponent college : colleges) {  
            college.print();  
        }  
    }  
}
```

# Result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231209210229.png)
