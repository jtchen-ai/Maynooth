**What is the difference between the template method and the strategy patterns?**

**Template Method Pattern:**
- **Purpose:** Defines the skeleton of an algorithm, deferring some steps to subclasses.
- **Characteristics:** Includes a template method that defines the algorithm's structure, with specific steps implemented by subclasses.
- **Focus:** Emphasizes on defining the structure of an algorithm, with subclasses responsible for implementing specific steps.
- **Flexibility:** Subclasses can selectively override or extend methods from the parent class.

**Strategy Pattern:**
- **Purpose:** Defines a family of algorithms, encapsulates each one, and makes them interchangeable, allowing the client to vary algorithms independently.
- **Characteristics:** Defines a set of algorithms, encapsulates each algorithm in a strategy class, making them interchangeable.
- **Focus:** Emphasizes defining a family of algorithms, making them independent of clients using them.
- **Flexibility:** Allows the selection of an algorithm at runtime.