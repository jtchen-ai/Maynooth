# question
**How many types of classes are used in the factory method pattern? Please discuss their functions briefly.**

1. **Abstract Product Class**: This is an interface or an abstract class that defines the common interface for objects created by the factory method. It typically contains a set of abstract methods representing the product's operations, which are implemented by concrete product classes. The abstract product class is visible to the client and defines the operations that the client needs but does not concern itself with the specifics of the product's implementation.
    
2. **Concrete Product Class**: These are the actual product classes that implement the interface or abstract methods defined by the abstract product class. Each concrete product class corresponds to a specific factory class in the Factory Method pattern. These classes are responsible for creating instances of a particular type of product and providing the specific implementation details of the product.
    
3. **Abstract Factory Class** (optional): It defines a set of related factory methods for creating a group of related products. This can be used to create a set of interrelated or interdependent product objects.
   (but when it has abstract factory class, it may can be abstract factory method pattern)
    
4. **Concrete Factory Class**: These classes implement the abstract factory class (if it exists) or directly implement the factory method. They are responsible for actually creating instances of concrete product objects. Each concrete factory class is typically associated with one or more concrete product classes.