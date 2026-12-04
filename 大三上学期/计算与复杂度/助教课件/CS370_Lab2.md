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
1. Initialize R* as a copy of the relation R.
2. For each element a∈A in the set A, add the element pair (a, a) to R*.
3. Repeat the following steps until R* no longer changes: 
	   a. For each element pair (a, b) in R, check if there exists an element pair (b, c) in R, where c∈A. 
	   b. If such element pair (b, c) exists, add the element pair (a, c) to R*.
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231007161208.png)

# code 
```java
import java.util.Scanner;  
  
public class ReflexiveTransitiveClosure {  
    public static void main(String[] args) {  
        Scanner scanner = new Scanner(System.in);  
  
//        int n = 4;  
//        int[][] R = new int[n][n];  
//        R[0][1] = 1;  
//        R[1][2] = 1;  
//        R[2][3] = 1;  
  
        int n = scanner.nextInt();  
        int[][] R = inputMatrix(n);  
  
        int[][] RStar = calculateReflexiveTransitiveClosure(R);  
  
        // print result  
        System.out.println("R* (Reflexive Transitive Closure):");  
        printMatrix(RStar);  
    }  
  
    public static int[][] calculateReflexiveTransitiveClosure(int[][] R) {  
        int n = R.length;  
        int[][] RStar = new int[n][n];  
          
        for (int i = 0; i < n; i++) {  
            for (int j = 0; j < n; j++) {  
                RStar[i][j] = R[i][j];  
            }  
        }  
  
        // calculate reflexive transitive closure  
        for (int i = 0; i < n; i++) {  
            RStar[i][i] = 1; // add reflexive relation
            for (int j = 0; j < n; j++) {  // add transitive relation
                if (RStar[i][j] == 1) {  
                    for (int k = 0; k < n; k++) {  
                        RStar[i][k] = RStar[i][k] | RStar[j][k];  
                    }  
                }  
            }  
        }  
  
        return RStar;  
    }  
  
    // the function used to print result
    public static void printMatrix(int[][] matrix) {  
        int n = matrix.length;  
        for (int i = 0; i < n; i++) {  
            for (int j = 0; j < n; j++) {  
                System.out.print(matrix[i][j] + " ");  
            }  
            System.out.println();  
        }  
    }  
  
    // the function used to input matrix
    public static int[][] inputMatrix(int n) {  
        Scanner scanner = new Scanner(System.in);  
        int[][] a = new int[n][n];  
        // Input matrix a  
        for (int i = 0; i < n; i++) {  
            for (int j = 0; j < n; j++) {  
                a[i][j] = scanner.nextInt();  
            }  
        }  
        return a;  
    }  
}
```

# result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20231007154823.png)
