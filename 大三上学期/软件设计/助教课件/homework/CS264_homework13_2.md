**Describe a usage scenario of visitor design patterns.**

Imagine a graphic editor application with various shapes like circles, rectangles, and triangles. Users need to perform operations like calculating area or adjusting colors. The Visitor pattern allows easy addition of new operations without modifying the shape classes by defining a visitor interface and implementing corresponding visit methods.

i.e.
1. When the classes corresponding to objects in the object structure rarely change, but there is a frequent need to define new operations on this object structure.
    
2. When there is a requirement to perform many different and unrelated operations on objects within an object structure, and there is a desire to avoid "polluting" the classes of these objects with these operations. Additionally, there is a preference not to modify these classes when adding new operations.