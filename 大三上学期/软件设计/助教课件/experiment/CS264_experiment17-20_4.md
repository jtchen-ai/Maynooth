# DirectorSignatureState
```java
package CS370.Experiment20;  
  
public class DirectorSignatureState implements PossibleState {  
  
   @Override  
   public void requestSupervisorSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("You've got signature from Supervisor.");  
  
   }  
  
   @Override  
   public void requestManagerSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("You've got signature from Manager.");  
  
   }  
  
   @Override  
   public void requestDirectorSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("You've got signature from Director.");  
  
   }  
  
   @Override  
   public void requestMoney(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("Withdrawing money for you now....");  
   }  
     
}
```

# ManagerSignatureState
```java
package CS370.Experiment20;  
  
public class ManagerSignatureState implements PossibleState{  
  
   @Override  
   public void requestSupervisorSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
       System.out.println("You've got signature from Supervisor.");  
  
   }  
  
   @Override  
   public void requestManagerSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("You've got signature from Manager.");  
   }  
  
   @Override  
   public void requestDirectorSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("Request for director's signature submitted!");  
      context.setCurrentState(new DirectorSignatureState());  
  
   }  
  
   @Override  
   public void requestMoney(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("Please finish your signature first!");  
  
   }  
  
}
```

# NoSignatureState
```java
package CS370.Experiment20;  
  
class NoSignatureState implements PossibleState {  
   @Override  
   public void requestSupervisorSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("Request for supervisor's signature submitted!");  
      context.setCurrentState(new SupervisorSignatureState());  
   }  
  
   @Override  
   public void requestManagerSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("You can not request manager signature now!");  
      }  
  
   @Override  
   public void requestDirectorSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("You can not request director signature now!");  
      }  
  
   @Override  
   public void requestMoney(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("Please finish your signature first!");  
      }  
  
  
  
  
}
```

# PossibleState
```java
package CS370.Experiment20;  
interface PossibleState {  
    void requestSupervisorSignature(Reimbursement context);  
    void requestManagerSignature(Reimbursement context);  
    void requestDirectorSignature(Reimbursement context);  
   void requestMoney(Reimbursement context);  
}
```

# Reimbursement
```java
package CS370.Experiment20;  
  
class Reimbursement {  
    private PossibleState currentState;  
  
    public Reimbursement() {  
        this.setCurrentState(new NoSignatureState());  
    }  
  
    public void setCurrentState(PossibleState currentState) {  
        this.currentState = currentState;  
    }  
  
    public void requestMoney() {  
        currentState.requestMoney(this);  
    }  
  
    public void requestSupervisorSignature() {  
       currentState.requestSupervisorSignature(this);  
    }  
  
    public void requestManagerSignature() {  
       currentState.requestManagerSignature(this);  
    }  
  
    public void requestDirectorSignature() {  
       currentState.requestDirectorSignature(this);  
    }  
}
```

# SupervisorSignatureState
```java
package CS370.Experiment20;  
  
public class SupervisorSignatureState implements PossibleState {  
  
   @Override  
   public void requestSupervisorSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("You've got signature from Supervisor.");  
   }  
  
   @Override  
   public void requestManagerSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("Request for manager's signature submitted!");  
      context.setCurrentState(new ManagerSignatureState());  
   }  
  
   @Override  
   public void requestDirectorSignature(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("You can not request director signature now!");  
   }  
  
   @Override  
   public void requestMoney(Reimbursement context) {  
      // TODO Auto-generated method stub  
      System.out.println("Please finish your signature first!");  
   }  
  
}
```

# Test
```java
package CS370.Experiment20;  
  
public class Test {  
    public static void main(String[] args) {  
        Reimbursement reimbursement = new Reimbursement();  
        reimbursement.requestMoney();  
        reimbursement.requestSupervisorSignature();  
        reimbursement.requestSupervisorSignature();  
        reimbursement.requestManagerSignature();  
        reimbursement.requestDirectorSignature();  
        reimbursement.requestMoney();  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231228062238.png)
