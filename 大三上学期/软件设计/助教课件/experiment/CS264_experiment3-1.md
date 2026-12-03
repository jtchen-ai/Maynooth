# UserBuilder
```java
public abstract class UserBuilder {  
  
    protected String lastName;  
    protected String firstName;  
    protected int age;  
    protected String address;  
    protected String telephoneNumber;  
  
    public UserBuilder lastName(String lastName) {  
        this.lastName = lastName;  
        return this;    }  
  
    public UserBuilder firstName(String firstName) {  
        this.firstName = firstName;  
        return this;    }  
  
    public UserBuilder age(int age) {  
        this.age = age;  
        return this;    }  
  
    public UserBuilder address(String address) {  
        this.address = address;  
        return this;    }  
  
    public UserBuilder telephoneNumber(String telephoneNumber) {  
        this.telephoneNumber = telephoneNumber;  
        return this;    }  
  
    public User build() {  
        return new User(this);  
    }  
  
}
```

# ComputerUserBuilder
```java
public class ComputerUserBuilder extends UserBuilder {  
  
    public ComputerUserBuilder(String lastName, String firstName) {  
        super.lastName(lastName);  
        super.firstName(firstName);  
    }  
  
}
```

# User
```java
public class User {  
  
    private final String lastName;  
  
    private final String firstName;  
  
    private final int age;  
  
    private final String address;  
  
    private final String telephoneNumber;  
  
    public User(UserBuilder builder) {  
        this.lastName = builder.lastName;  
        this.firstName = builder.firstName;  
        this.age = builder.age;  
        this.address = builder.address;  
        this.telephoneNumber = builder.telephoneNumber;  
    }  
  
    public String showUserInfo() {  
        return "User{" +  
                "lastName='" + lastName + '\'' +  
                ", firstName='" + firstName + '\'' +  
                ", age=" + age +  
                ", address='" + address + '\'' +  
                ", telephoneNumber='" + telephoneNumber + '\'' +  
                '}';  
    }  
  
}
```

# Test
```java
public class Test {  
  
    public static void main(String[] args) {  
        UserBuilder builder1 = new ComputerUserBuilder("test1", "test2");  
        User user1 = builder1.build();  
        System.out.println(user1.showUserInfo());  
  
        UserBuilder builder2 = new ComputerUserBuilder("test3", "test4");  
        User user2 = builder2.age(21)  
                .address("FZU")  
                .telephoneNumber("183xxxxxxxx")  
                .build();  
        System.out.println(user2.showUserInfo());  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231007012815.png)
