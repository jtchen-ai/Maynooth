# Describe
We can use Facade Pattern in this problem.

# Code
## Bank
```java
class Bank {  
    public boolean hasEnoughDeposits(double deposits, double amount) {  
        // Check whether the customer has enough deposits  
        return deposits >= amount;  
    }  
}
```

## Client
```java
public class Client {  
    public static void main(String[] args) {  
        // Create a Customer instance  
        Customer customer = new Customer("John", 150000, true, false);  
  
        // Create subsystem instances  
        Bank bank = new Bank();  
        Credit credit = new Credit();  
        Loan loan = new Loan();  
  
        // Create a Mortgage facade instance with subsystems  
        Mortgage mortgage = new Mortgage(bank, credit, loan);  
  
        // Example usage: Check if the customer is eligible for a loan of $100,000  
        double loanAmount = 100000;  
  
        // Check loan approval conditions using the Mortgage facade  
        boolean loanApproved = mortgage.isLoanApproved(customer, loanAmount);  
  
        // Display the result  
        if (loanApproved) {  
            System.out.println(customer.getName() + " is eligible for the loan.");  
        } else {  
            System.out.println(customer.getName() + " is not eligible for the loan.");  
        }  
    }  
}
```

## Credit
```java
class Credit {  
    public boolean hasGoodCredit(boolean goodCredit) {  
        // Check whether the customer has good credit  
        return goodCredit;  
    }  
}
```

## Customer
```java
class Customer {  
    private String name;  
    private double deposits;  
    private boolean goodCredit;  
    private boolean badLoanRecords;  
  
    public Customer(String name, double deposits, boolean goodCredit, boolean badLoanRecords) {  
        this.name = name;  
        this.deposits = deposits;  
        this.goodCredit = goodCredit;  
        this.badLoanRecords = badLoanRecords;  
    }  
  
    public String getName() {  
        return name;  
    }  
  
    public double getDeposits() {  
        return deposits;  
    }  
  
    public boolean hasGoodCredit() {  
        return goodCredit;  
    }  
  
    public boolean hasBadLoanRecords() {  
        return badLoanRecords;  
    }  
}
```

## Loan
```java
class Loan {  
    public boolean hasBadLoanRecords(boolean badLoanRecords) {  
        // Check whether the customer has bad loan records  
        return badLoanRecords;  
    }  
}
```

## Mortgage
```java
class Mortgage {  
    private Bank bank;  
    private Credit credit;  
    private Loan loan;  
  
    public Mortgage(Bank bank, Credit credit, Loan loan) {  
        this.bank = bank;  
        this.credit = credit;  
        this.loan = loan;  
    }  
  
    // Facade method to check all conditions for loan approval using Customer attributes  
    public boolean isLoanApproved(Customer customer, double loanAmount) {  
        // Check conditions using customer attributes and subsystems  
        boolean enoughDeposits = bank.hasEnoughDeposits(customer.getDeposits(), loanAmount);  
        boolean goodCredit = credit.hasGoodCredit(customer.hasGoodCredit());  
        boolean noBadLoanRecords = !loan.hasBadLoanRecords(customer.hasBadLoanRecords());  
  
        // Make a decision based on conditions  
        return enoughDeposits && goodCredit && noBadLoanRecords;  
    }  
}
```

# Result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231209200514.png)

