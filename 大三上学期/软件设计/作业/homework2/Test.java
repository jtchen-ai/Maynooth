package homework2_2;

public class Test {
    public static void main(String[] args) throws CloneNotSupportedException{
        Log weekly = new Weeklylog("张三", "2024-09-05", "完成第二次作业");
        Log weekly2;
        weekly2 = weekly.clone();

        Weeklylog log1 = (Weeklylog) weekly;
        Weeklylog log2 = (Weeklylog) weekly2;

        System.out.println("log1.name: " + log1.getName());
        System.out.println("log1.date: " + log1.getDate());
        System.out.println("log1.content: " + log1.getContent());

        System.out.println("log2.name: " + log2.getName());
        System.out.println("log2.date: " + log2.getDate());
        System.out.println("log2.content: " + log2.getContent());
        System.out.println("log1 == log2: " + (log1 == log2));


    }
}
