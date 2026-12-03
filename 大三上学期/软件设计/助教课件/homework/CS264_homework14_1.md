**When should we use the observer pattern?**
-   
    An abstract model has two aspects, where one aspect depends on the other. Encapsulating these aspects in independent objects allows them to change and be reused independently.
    
- A change in one object will cause changes in one or more other objects, without knowing the specific number of objects that will be affected, thereby reducing the coupling between objects.
    
- An object must notify other objects without knowing who those objects are.
    
- There is a need to create a trigger chain in the system, where the behavior of object A will affect object B, the behavior of B will affect object C, and so on. The Observer pattern can be used to create a chain-trigger mechanism.