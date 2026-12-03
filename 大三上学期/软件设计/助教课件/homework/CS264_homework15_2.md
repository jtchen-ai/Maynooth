**What are the advantages and disadvantages of proxy pattern?**
(I guess the meaning of this question is about strategy pattern but not proxy pattern)

  
Advantages:

1. **Flexibility:** Algorithms can be easily switched.
2. **Avoidance of Complex Conditionals:** Helps in avoiding multiple conditional statements.
3. **Good Extensibility:** Easily accommodates new algorithms.

Disadvantages:

1. **Proliferation of Strategy Classes:** The number of strategy classes may increase.
2. **Exposure of All Strategy Classes:** All strategy classes need to be exposed externally.