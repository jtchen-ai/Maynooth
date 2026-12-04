---
tags:
  - CS370
---

# part1
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230911200851.png)

## code
```java
package CS370;  
  
import java.util.Arrays;  
import java.util.Random;  
  
public class bubblesort {  
    public static int c = 0;  
  
    public static void main(String args[]) {  
        int[] arr1 = randomnum(10);  
        int[] arr2 = randomnum(100);  
        int[] arr3 = randomnum(1000);  
        int[] arr1f = bubble(arr1);  
        System.out.println("排序前的数组：" + Arrays.toString(arr1));  
        System.out.println("排序后的数组：" + Arrays.toString(arr1f));  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
        int[] arr2f = bubble(arr2);  
        System.out.println("排序前的数组：" + Arrays.toString(arr2));  
        System.out.println("排序后的数组：" + Arrays.toString(arr2f));  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
        int[] arr3f = bubble(arr3);  
        System.out.println("排序前的数组：" + Arrays.toString(arr3));  
        System.out.println("排序后的数组：" + Arrays.toString(arr3f));  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
  
    }  
  
  
    public static int[] bubble(int[] arr){  
        int temp = 0;  
        boolean flag = false;  
  
        int[] arrif = new int[arr.length];  
        for (int i = 0; i < arr.length; i++) {  
            arrif[i] = arr[i];  
        }  
  
        for (int j = 0; j < arrif.length - 1; j++) {  
            for (int i = 0; i < arrif.length-1 -j ; i++) {  
                c++;  
                if (arrif[i] > arrif[i+1]){  
                    temp = arrif[i];  
                    arrif[i] = arrif[i+1];  
                    arrif[i+1] = temp;  
                    flag = true;  
                }  
            }  
            if (flag == false){  
                break;  
            }else {  
                flag = false;  
            }  
        }  
        return arrif;  
    }  
  
    public static int[] randomnum(int n) {  
        Random random = new Random();  
        int[] num = new int[n];  
        for (int i = 0; i < n; i++) {  
            num[i] = random.nextInt(10000);  
        }  
        return num;  
  
    }  
  
}
```
## result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230911164433.png)


# part2
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230911200902.png)

```java
package CS370;  
  
import java.util.Arrays;  
import java.util.Random;  
  
public class insertionsort {  
    public static int c = 0;  
  
    public static void main(String args[]) {  
        int[] arr1 = randomnum(10);  
        int[] arr2 = randomnum(100);  
        int[] arr3 = randomnum(1000);  
        int[] arr1f = insertion(arr1);  
        System.out.println("排序前的数组：" + Arrays.toString(arr1));  
        System.out.println("排序后的数组：" + Arrays.toString(arr1f));  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
        int[] arr2f = insertion(arr2);  
        System.out.println("排序前的数组：" + Arrays.toString(arr2));  
        System.out.println("排序后的数组：" + Arrays.toString(arr2f));  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
        int[] arr3f = insertion(arr3);  
        System.out.println("排序前的数组：" + Arrays.toString(arr3));  
        System.out.println("排序后的数组：" + Arrays.toString(arr3f));  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
    }  
  
    public static int[] insertion(int[] arr1) {  
  
        int[] arr1f = new int[arr1.length];  
        for (int i = 0; i < arr1.length; i++) {  
            arr1f[i] = arr1[i];  
        }  
  
        for (int i = 1; i < arr1f.length; i++) {  
            int temp = arr1f[i];  
            int j;  
            for (j = i - 1; j >= 0 && temp < arr1f[j]; j--) {  
                c++;  
                arr1f[j + 1] = arr1f[j];  
            }  
            arr1f[j + 1] = temp;  
        }  
        return arr1f;  
  
    }  
  
    public static int[] randomnum(int n) {  
        Random random = new Random();  
        int[] num = new int[n];  
        for (int i = 0; i < n; i++) {  
            num[i] = random.nextInt(10000);  
        }  
        return num;  
  
    }  
}
```
## result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230911164510.png)

# part3
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230911200912.png)

```java
package CS370;  
  
import java.util.Arrays;  
import java.util.Random;  
  
public class mergesort {  
    public static int c = 0;  
  
    public static void main(String args[]) {  
        int[] arr1 = randomnum(10);  
        int[] arr2 = randomnum(100);  
        int[] arr3 = randomnum(1000);  
  
        int[] tmp1 = new int[arr1.length];  
        System.out.println("n=10");  
        System.out.println("排序前的数组：" + Arrays.toString(arr1));  
        mergeSort(arr1,0,arr1.length - 1,tmp1);  
        System.out.println("排序后的数组：" + Arrays.toString(arr1));  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
        int[] tmp2 = new int[arr2.length];  
        System.out.println("n=100");  
        mergeSort(arr2,0,arr2.length - 1,tmp2);  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
        int[] tmp3 = new int[arr3.length];  
        System.out.println("n=1000");  
        mergeSort(arr3,0,arr3.length - 1,tmp3);  
        System.out.println("算法比较次数：" + c);  
        c = 0;  
  
    }  
  
    public static void merge(int[] arr,int low,int mid,int high,int[] tmp){  
        int i = 0;  
        int j = low,k = mid+1;  //左边序列和右边序列起始索引  
        while(j <= mid && k <= high){  
            c++;  
            if(arr[j] < arr[k]){  
                tmp[i++] = arr[j++];  
            }else{  
                tmp[i++] = arr[k++];  
            }  
        }  
        //若左边序列还有剩余，则将其全部拷贝进tmp[]中  
        while(j <= mid){  
            c++;  
            tmp[i++] = arr[j++];  
        }  
  
        while(k <= high){  
            c++;  
            tmp[i++] = arr[k++];  
        }  
  
        for(int t=0;t<i;t++){  
            arr[low+t] = tmp[t];  
        }  
    }  
  
    public static void mergeSort(int[] arr,int low,int high,int[] tmp){  
        if(low<high){  
            int mid = (low+high)/2;  
            mergeSort(arr,low,mid,tmp); //对左边序列进行归并排序  
            mergeSort(arr,mid+1,high,tmp);  //对右边序列进行归并排序  
            merge(arr,low,mid,high,tmp);    //合并两个有序序列  
        }  
    }  
  
  
    public static int[] randomnum(int n) {  
        Random random = new Random();  
        int[] num = new int[n];  
        for (int i = 0; i < n; i++) {  
            num[i] = random.nextInt(10000);  
        }  
        return num;  
  
    }  
}
```
## result
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20230911200451.png)
