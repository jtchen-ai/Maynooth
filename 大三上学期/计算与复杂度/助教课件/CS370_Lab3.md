---
tags:
  - CS370
---

Student Number: 
	Fzu: 
	MU:
Student Name:
	Lianggang Pan
Program Language:
	Java
# algorithm
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021182847.png)

# code 
```java
package CS370.ex1_3;  
  
import java.util.Scanner;  
  
public class LanguageRecognition {  
    public static void main(String[] args) {  
        Scanner scanner = new Scanner(System.in);  
        String input = scanner.next();  
//        String input = "11011011011";  
        if (recognizeLanguage(input)) {  
            System.out.println("Yes");  
        } else {  
            System.out.println("No");  
        }  
    }  
  
    public static boolean recognizeLanguage(String input) {  
        int count = 0;  
        for (int i = 0; i < input.length(); i++) {  
            if (input.charAt(i) == '0') {  
                count = 0; // When encountering '0', reset the counter  
            } else if (input.charAt(i) == '1') {  
                count++; // When encountering '1', increment the counter  
                if (count == 3) {  
                    return false; // If the counter reaches 3, return No  
                }  
            }  
        }  
        return true; // If the entire string is read without the counter reaching 3, return Yes  
    }  
}
```
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021173156.png)

# result
![image.png|183](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021172950.png)
![image.png|70](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021173016.png)
![image.png|105](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021173035.png)
![image.png|127](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231021173050.png)
