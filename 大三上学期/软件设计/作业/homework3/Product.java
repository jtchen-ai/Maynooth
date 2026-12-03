package homework3_2;

import java.util.LinkedList;

class Product {
    private LinkedList<String> parts;
    public Product(){
        parts = new LinkedList<String>();
    }
    public void add(String part){
        parts.addLast(part);
    }
    public void showProduct(){
        System.out.println("\nProduct completed as below :");
        for(String part: parts){
            System.out.println(part);
        }
    }
}
