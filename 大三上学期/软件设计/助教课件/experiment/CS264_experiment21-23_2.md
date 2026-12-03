# BudgetHandler
```java
interface BudgetHandler {  
    boolean handle(int amount);  
    void setNextHandler(BudgetHandler handler);  
}
```

# CFO
```java
public class CFO implements BudgetHandler {  
    private BudgetHandler nextHandler;  
  
    @Override  
    public void setNextHandler(BudgetHandler handler) {  
        this.nextHandler = handler;  
    }  
  
    @Override  
    public boolean handle(int amount) {  
        if (amount <= 50000) {  
            System.out.println("CFO approved the budget for: " + amount);  
            return true;        } else if (nextHandler != null) {  
            return nextHandler.handle(amount);  
        }  
        return false;  
    }  
}
```

# Experiment22_1
```java
public class Experiment22_1 {  
    public static void main(String[] args) {  
        GroupLeader leader = new GroupLeader();  
        Manager manager = new Manager();  
        CFO cfo = new CFO();  
  
        leader.setNextHandler(manager);  
        manager.setNextHandler(cfo);  
  
        int amount = 11000;  
        System.out.println(String.format("I needs to buy a Mac laptop with a budget of: %d", amount));  
  
        if (leader.handle(amount)) {  
            System.out.println("thanks");  
        } else {  
            System.out.println("unfortunately");  
        }  
    }  
}
```

# GroupLeader
```java
public class  GroupLeader implements BudgetHandler {  
    private BudgetHandler nextHandler;  
  
    @Override  
    public void setNextHandler(BudgetHandler handler) {  
        this.nextHandler = handler;  
    }  
  
    @Override  
    public boolean handle(int amount) {  
        if (amount <= 1000) {  
            System.out.println("GroupLeader approved the budget for: " + amount);  
            return true;        } else if (nextHandler != null) {  
            return nextHandler.handle(amount);  
        }  
        return false;  
    }  
}
```

# Manager
```java
public class Manager implements BudgetHandler {  
    private BudgetHandler nextHandler;  
  
    @Override  
    public void setNextHandler(BudgetHandler handler) {  
        this.nextHandler = handler;  
    }  
  
    @Override  
    public boolean handle(int amount) {  
        if (amount <= 10000) {  
            System.out.println("Manager approved the budget for: " + amount);  
            return true;        } else if (nextHandler != null) {  
            return nextHandler.handle(amount);  
        }  
        return false;  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240109210255.png)
